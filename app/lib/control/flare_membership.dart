import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../data/local_state_storage.dart';
import 'flare_invites.dart';

enum MembershipTerm { monthly, annual }

class MembershipOffer {
  const MembershipOffer({
    required this.term,
    required this.price,
    required this.currency,
    required this.localizedPrice,
    this.localizedMonthlyPrice,
    this.trialDays,
  });

  final MembershipTerm term;
  final double price;
  final String currency;
  final String localizedPrice;
  final String? localizedMonthlyPrice;
  final int? trialDays;
}

class MembershipSnapshot {
  const MembershipSnapshot(
    this.appUserId,
    this.expiresAt, {
    this.promotional = false,
    this.inviteExpiresAt,
  });

  final String appUserId;
  final DateTime? expiresAt;
  final bool promotional;
  final DateTime? inviteExpiresAt;

  // Keep the invite source on an inactive record so a promotional snapshot
  // cannot override an explicit invite revocation.
  bool get _tracksInvite =>
      inviteExpiresAt != null || (promotional && expiresAt == null);

  bool isActiveAt(DateTime time) =>
      appUserId.isNotEmpty && (expiresAt?.isAfter(time) ?? false);

  MembershipSnapshot withInviteExpiry(DateTime end) {
    final current = expiresAt;
    final expires = current != null && current.isBefore(end) ? current : end;
    return MembershipSnapshot(
      appUserId,
      expires,
      promotional: promotional,
      inviteExpiresAt: expires,
    );
  }
}

abstract interface class MembershipStore {
  Future<MembershipSnapshot> refresh();
  Future<List<MembershipOffer>> offers();
  Future<MembershipSnapshot?> purchase(MembershipTerm term);
  Future<MembershipSnapshot> restore();
}

/// Previous SDK releases kept their entitlement in the SDK's on-device cache.
/// Only read the current identity and cache here; refresh is a separate call.
abstract interface class CachedMembershipStore {
  Future<String> currentAppUserId();
  Future<MembershipSnapshot?> cachedMembership();
}

/// One lifetime owner for subscription operations and the current RC identity.
class FlareMembership extends ChangeNotifier {
  FlareMembership(
    this._store, {
    DateTime Function()? now,
    this._offerStorage,
    this._entitlementStorage,
    this._refreshTimeout = const Duration(seconds: 15),
    this._invites,
  }) : _now = now ?? DateTime.now;

  /// US reference prices, matching the StoreKit configuration. The store
  /// supplies the actual localized prices and trial eligibility before purchase.
  static const referenceOffers = [
    MembershipOffer(
      term: MembershipTerm.monthly,
      price: 2.99,
      currency: 'USD',
      localizedPrice: r'$2.99',
    ),
    MembershipOffer(
      term: MembershipTerm.annual,
      price: 19.99,
      currency: 'USD',
      localizedPrice: r'$19.99',
      localizedMonthlyPrice: r'$1.67',
    ),
  ];

  static const _offerCacheKey = 'flare.membership.offer-prices.v1';
  static const _entitlementCacheKey = 'flare.membership.entitlement.v1';
  static const _cacheTimeout = Duration(seconds: 3);

  final MembershipStore _store;
  final DateTime Function() _now;
  final LocalStateStorage? _offerStorage;
  final LocalStateStorage? _entitlementStorage;
  final Duration _refreshTimeout;
  final MembershipInvites? _invites;
  List<MembershipOffer>? _cachedOffers;
  Future<List<MembershipOffer>>? _offersRequest;
  MembershipSnapshot? _snapshot;
  Future<bool>? _refresh;
  Future<void>? _cacheLoad;
  Future<void> _entitlementWrites = Future.value();
  Timer? _expiryTimer;
  int _generation = 0;
  bool _disposed = false;
  bool _busy = false;

  bool get busy => _busy;
  List<MembershipOffer> get fallbackOffers => referenceOffers;
  bool get isPremium => _snapshot?.isActiveAt(_now()) ?? false;
  String? get activeAppUserId => isPremium ? _snapshot?.appUserId : null;
  bool get canRedeemInvite => _invites != null;
  DateTime? get inviteExpiresAt =>
      isPremium ? _snapshot?.inviteExpiresAt : null;

  Future<List<MembershipOffer>> offers() => _offersRequest ??= _loadOffers()
      .whenComplete(() => _offersRequest = null);

  Future<List<MembershipOffer>> _loadOffers() async {
    final offers = await _store.offers();
    if (offers.isEmpty) return offers;

    // Cached prices are display estimates. Trials depend on live eligibility.
    final prices = [
      for (final offer in offers)
        MembershipOffer(
          term: offer.term,
          price: offer.price,
          currency: offer.currency,
          localizedPrice: offer.localizedPrice,
          localizedMonthlyPrice: offer.localizedMonthlyPrice,
        ),
    ];
    _cachedOffers = List.unmodifiable(prices);
    try {
      await _offerStorage?.write(
        _offerCacheKey,
        jsonEncode([
          for (final offer in prices)
            {
              'term': offer.term.name,
              'price': offer.price,
              'currency': offer.currency,
              'localizedPrice': offer.localizedPrice,
              'localizedMonthlyPrice': offer.localizedMonthlyPrice,
            },
        ]),
      );
    } on Object {
      // A local cache failure cannot block a live purchase.
    }
    return offers;
  }

  Future<List<MembershipOffer>> cachedOffers() async {
    if (_cachedOffers case final prices?) return prices;
    try {
      final encoded = await _offerStorage?.read(_offerCacheKey);
      final decoded = encoded == null ? null : jsonDecode(encoded);
      final prices = [
        if (decoded case final List<Object?> entries)
          for (final entry in entries) ?_readOffer(entry),
      ];
      // A live request may finish while the storage read is in progress.
      return _cachedOffers ??= List.unmodifiable(prices);
    } on Object {
      return _cachedOffers ?? const [];
    }
  }

  MembershipOffer? _readOffer(Object? entry) {
    if (entry
        case {
          'term': final String name,
          'price': final num price,
          'currency': final String currency,
          'localizedPrice': final String localizedPrice,
          'localizedMonthlyPrice': final String? monthlyPrice,
        }
        when price.isFinite &&
            price > 0 &&
            currency.isNotEmpty &&
            localizedPrice.isNotEmpty) {
      for (final term in MembershipTerm.values) {
        if (term.name != name) continue;
        return MembershipOffer(
          term: term,
          price: price.toDouble(),
          currency: currency,
          localizedPrice: localizedPrice,
          localizedMonthlyPrice: monthlyPrice,
        );
      }
    }
    return null;
  }

  Future<void> loadCached() => _cacheLoad ??= _restoreEntitlement().timeout(
    _cacheTimeout,
    onTimeout: () {
      // The local read and migration share a single startup budget. Reject
      // late cache results before allowing a live request to take over.
      _generation++;
    },
  );

  Future<void> _restoreEntitlement() async {
    final store = _store;
    final storage = _entitlementStorage;
    if (store is! CachedMembershipStore || storage == null) return;
    final cachedStore = store as CachedMembershipStore;
    final generation = _generation;
    try {
      final savedJson = await storage.read(_entitlementCacheKey);
      if (_disposed || generation != _generation) return;
      final uid = await cachedStore.currentAppUserId();
      if (_disposed || generation != _generation || uid.isEmpty) return;
      if (savedJson != null) {
        final saved = _decodeEntitlement(savedJson);
        if (saved.appUserId == uid) {
          // An expired or explicitly inactive decision also takes precedence
          // over a possibly older SDK cache for this same identity.
          _publish(saved);
          return;
        }
      }

      final legacy = await cachedStore.cachedMembership();
      if (legacy == null ||
          legacy.appUserId != uid ||
          !legacy.isActiveAt(_now())) {
        return;
      }
      // The Android cache identifies promotions, not their source. An
      // inactive invite lookup cannot revoke an unrelated store promotion.
      final inviteEnd = legacy.inviteExpiresAt;
      await _commit(
        generation,
        inviteEnd == null ? legacy : legacy.withInviteExpiry(inviteEnd),
      );
    } on Object {
      // An unreadable local decision must not block startup or a live check.
    }
  }

  MembershipSnapshot _decodeEntitlement(String raw) {
    final data = jsonDecode(raw);
    if (data case {
      'appUserId': final String uid,
      'expiresAt': final String? expiration,
      'promotional': final bool promotional,
      'inviteExpiresAt': final String? inviteExpiration,
    } when uid.isNotEmpty) {
      final expires = expiration == null ? null : DateTime.parse(expiration);
      // A persisted invitation always stores the same effective deadline in
      // both fields. Reject contradictory records and normalized invalid dates.
      if ((expires == null ||
              (expires.isUtc && expires.toIso8601String() == expiration)) &&
          (inviteExpiration == null ||
              (promotional && inviteExpiration == expiration))) {
        return MembershipSnapshot(
          uid,
          expires,
          promotional: promotional,
          inviteExpiresAt: inviteExpiration == null ? null : expires,
        );
      }
    }
    throw const FormatException('Invalid membership entitlement cache');
  }

  Future<bool> refresh() {
    if (_busy || _disposed) return Future.value(isPremium);
    return _refresh ??= _load().whenComplete(() => _refresh = null);
  }

  Future<MembershipSnapshot> _refreshFromStore() =>
      _store.refresh().timeout(_refreshTimeout);

  Future<bool> _load() async {
    await loadCached();
    if (_busy || _disposed) return isPremium;
    final generation = _generation;
    try {
      MembershipSnapshot snapshot;
      try {
        snapshot = await _refreshFromStore();
      } on Exception {
        // A failed store refresh is not an invitation decision. Reconcile
        // known invites directly with the Worker using the local identity.
        final previous = _snapshot;
        if (previous == null ||
            !previous._tracksInvite ||
            _invites == null ||
            previous.appUserId != await _localUserId()) {
          return isPremium;
        }
        snapshot = MembershipSnapshot(previous.appUserId, null);
      }
      if (_disposed || generation != _generation) return isPremium;
      await _commit(generation, await _withInviteStatus(snapshot));
    } on Exception {
      // A failed refresh gives us no new decision. Keep the local expiry.
    }
    return isPremium;
  }

  Future<bool> purchase(MembershipTerm term) =>
      _transact(() => _store.purchase(term));

  Future<bool> restore() => _transact(_store.restore);

  Future<String?> _localUserId() async {
    final store = _store;
    if (store is! CachedMembershipStore) return null;
    return (store as CachedMembershipStore).currentAppUserId().timeout(
      _cacheTimeout,
    );
  }

  Future<InviteResult> redeemInvite(String code) async {
    final invites = _invites;
    if (invites == null || _disposed || _busy) return InviteResult.unavailable;
    final input = code.trim();
    if (input.isEmpty) return InviteResult.invalid;

    var outcome = InviteResult.unavailable;
    try {
      await _transact(() async {
        final uid = await _localUserId();
        if (uid == null || uid.isEmpty || _disposed) return null;
        final before = _snapshot;
        if (before != null &&
            before.appUserId == uid &&
            before.isActiveAt(_now()) &&
            !before.promotional) {
          outcome = InviteResult.alreadyMember;
          return null;
        }
        var reply = await invites.redeem(uid, input);
        // A previous POST may have succeeded without reaching this device.
        // Recover only a verified grant for this identity, never replay a POST.
        if (reply.result == InviteResult.activeInvite ||
            reply.result == InviteResult.alreadyRedeemed) {
          final status = await invites.status(uid);
          if (status.result == InviteResult.active) reply = status;
        }
        if (_disposed || await _localUserId() != uid) return null;
        outcome = reply.result;
        if (outcome != InviteResult.active) return null;

        final end = reply.expiresAt;
        if (end == null || !end.isAfter(_now())) {
          outcome = InviteResult.unavailable;
          return null;
        }
        return MembershipSnapshot(
          uid,
          end,
          promotional: true,
          inviteExpiresAt: end,
        );
      });
      if (!_disposed && outcome == InviteResult.active) {
        // Warm the SDK cache only. This response can lag the verified grant.
        _refreshFromStore().ignore();
      } else if (!_disposed &&
          !isPremium &&
          (outcome == InviteResult.alreadyMember ||
              outcome == InviteResult.activeInvite)) {
        unawaited(refresh());
      }
    } on Exception {
      // An unavailable backend does not replace the last verified decision.
    }
    return outcome;
  }

  Future<MembershipSnapshot> _withInviteStatus(
    MembershipSnapshot snapshot,
  ) async {
    final previous = _snapshot;
    final previousInvite =
        previous?.appUserId == snapshot.appUserId &&
            (previous?._tracksInvite ?? false)
        ? previous
        : null;
    // A new redemption is already verified. For existing invites, only
    // Worker status can revise the deadline, even if RC is empty or stale.
    final active = snapshot.isActiveAt(_now());
    if (snapshot.inviteExpiresAt != null ||
        (active && !snapshot.promotional) ||
        (previousInvite == null && !active)) {
      return snapshot;
    }
    final fallback = previousInvite ?? snapshot;
    final invites = _invites;
    if (invites == null) return fallback;
    try {
      final status = await invites
          .status(snapshot.appUserId)
          .timeout(_refreshTimeout);
      final end = status.expiresAt;
      if (status.result == InviteResult.active && end != null) {
        return MembershipSnapshot(
          snapshot.appUserId,
          end,
          promotional: true,
          inviteExpiresAt: end,
        );
      }
      if (status.result == InviteResult.alreadyMember && active) {
        return snapshot;
      }
      if (previousInvite != null &&
          (status.result == InviteResult.inactive ||
              status.result == InviteResult.alreadyMember)) {
        return MembershipSnapshot(snapshot.appUserId, null, promotional: true);
      }
    } on Exception {
      // An invite check may fail independently of RevenueCat.
    }
    return fallback;
  }

  Future<bool> _transact(Future<MembershipSnapshot?> Function() action) async {
    await loadCached();
    if (_busy || _disposed) return false;
    _busy = true;
    final generation = _generation;
    notifyListeners();
    try {
      final snapshot = await action();
      if (generation == _generation && snapshot != null) {
        final resolved = await _withInviteStatus(snapshot);
        // Only a new decision supersedes an in-flight refresh. Cancellation
        // and failed restores must not discard grants or revocations.
        if (generation == _generation) await _commit(++_generation, resolved);
      }
      return isPremium;
    } finally {
      _busy = false;
      if (!_disposed) notifyListeners();
    }
  }

  /// The Worker can reject a cached RC decision after expiry or revocation.
  void rejectPremium() {
    final current = _snapshot;
    if (current == null) return;
    unawaited(
      _commit(
        ++_generation,
        MembershipSnapshot(
          current.appUserId,
          null,
          promotional: current._tracksInvite,
        ),
      ),
    );
  }

  Future<void> _commit(int generation, MembershipSnapshot snapshot) async {
    if (_disposed || generation != _generation || snapshot.appUserId.isEmpty) {
      return;
    }
    final storage = _entitlementStorage;
    if (storage != null) {
      final encoded = jsonEncode({
        'appUserId': snapshot.appUserId,
        'expiresAt': snapshot.expiresAt?.toUtc().toIso8601String(),
        'promotional': snapshot.promotional,
        'inviteExpiresAt': snapshot.inviteExpiresAt?.toUtc().toIso8601String(),
      });
      // Queue writes in decision order, including revocations, so a slower
      // write for an older decision can never replace a newer one on disk.
      _entitlementWrites = _entitlementWrites.then((_) async {
        try {
          await storage.write(_entitlementCacheKey, encoded);
        } on Object {
          // A storage error must not discard the verified in-memory decision.
        }
      });
    }
    _publish(snapshot);
    // Bound the caller's wait only. The underlying queue stays ordered even
    // when the storage backend resumes after the timeout.
    await _entitlementWrites.timeout(_cacheTimeout, onTimeout: () {});
  }

  void _publish(MembershipSnapshot? snapshot) {
    if (_disposed) return;
    _snapshot = snapshot;
    _expiryTimer?.cancel();
    final expiresAt = snapshot?.expiresAt;
    if (expiresAt != null && expiresAt.isAfter(_now())) {
      _expiryTimer = Timer(expiresAt.difference(_now()), () {
        if (!_disposed) notifyListeners();
      });
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _expiryTimer?.cancel();
    _invites?.close();
    super.dispose();
  }
}
