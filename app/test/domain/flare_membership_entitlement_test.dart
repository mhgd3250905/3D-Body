import 'dart:async';
import 'dart:convert';

import 'package:flare/control/flare_invites.dart';
import 'package:flare/control/flare_membership.dart';
import 'package:flare/data/local_state_storage.dart';
import 'package:flutter_test/flutter_test.dart';

const _account = 'member-1';

class _MemoryStorage implements LocalStateStorage {
  final values = <String, String>{};
  Completer<void>? delayWrite;

  @override
  Future<String?> read(String key) async => values[key];

  @override
  Future<void> write(String key, String value) async {
    await delayWrite?.future;
    values[key] = value;
  }
}

class _Store implements MembershipStore, CachedMembershipStore {
  String userId = _account;
  MembershipSnapshot? legacy;
  Completer<MembershipSnapshot?>? pendingLegacy;
  MembershipSnapshot? purchased;
  Future<MembershipSnapshot> Function()? remote;
  int refreshes = 0;

  @override
  Future<String> currentAppUserId() async => userId;

  @override
  Future<MembershipSnapshot?> cachedMembership() async {
    if (pendingLegacy case final request?) return request.future;
    return legacy;
  }

  @override
  Future<MembershipSnapshot> refresh() async {
    refreshes++;
    final fetch = remote;
    if (fetch == null) throw Exception('Network unavailable');
    return fetch();
  }

  @override
  Future<List<MembershipOffer>> offers() async => const [];

  @override
  Future<MembershipSnapshot?> purchase(MembershipTerm term) async => purchased;

  @override
  Future<MembershipSnapshot> restore() async => throw Exception('Offline');
}

class _Invites implements MembershipInvites {
  InviteReply reply = (result: InviteResult.unavailable, expiresAt: null);
  InviteReply? redemption;
  final redeemed = <String>[];
  void Function()? onRedeem;

  @override
  Future<InviteReply> status(String appUserId) async => reply;

  @override
  Future<InviteReply> redeem(String appUserId, String code) async {
    redeemed.add(appUserId);
    onRedeem?.call();
    return redemption ?? (result: InviteResult.unavailable, expiresAt: null);
  }

  @override
  void close() {}
}

void main() {
  final start = DateTime.utc(2026, 12, 11, 6);
  final inviteEnd = start.add(const Duration(days: 3, hours: 4, seconds: 7));

  for (final scenario in ['cancel', 'failed restore', 'purchase']) {
    test('concurrent refresh respects the decision after $scenario', () async {
      final response = Completer<MembershipSnapshot>();
      final started = Completer<void>();
      final active = MembershipSnapshot(_account, inviteEnd);
      final store = _Store()
        ..legacy = scenario == 'failed restore' ? active : null
        ..purchased = scenario == 'purchase' ? active : null
        ..remote = () {
          started.complete();
          return response.future;
        };
      final membership = FlareMembership(
        store,
        entitlementStorage: _MemoryStorage(),
        now: () => start,
      );
      addTearDown(membership.dispose);
      final refreshing = membership.refresh();
      await started.future;
      if (scenario == 'failed restore') {
        expect(membership.isPremium, isTrue);
        await expectLater(membership.restore(), throwsException);
      } else {
        expect(
          await membership.purchase(MembershipTerm.annual),
          scenario == 'purchase',
        );
      }
      response.complete(
        scenario == 'cancel'
            ? active
            : const MembershipSnapshot(_account, null),
      );
      expect(await refreshing, scenario != 'failed restore');
      expect(
        membership.activeAppUserId,
        scenario == 'failed restore' ? isNull : _account,
      );
    });
  }

  for (final upgrading in [true, false]) {
    test(
      'store promotion alone is not an invite (upgrade: $upgrading)',
      () async {
        final promotion = MembershipSnapshot(
          _account,
          inviteEnd,
          promotional: true,
        );
        final store = _Store()
          ..legacy = upgrading ? promotion : null
          ..remote = () async => promotion;
        final invites = _Invites()
          ..reply = (result: InviteResult.inactive, expiresAt: null);
        final storage = _MemoryStorage();
        final membership = FlareMembership(
          store,
          entitlementStorage: storage,
          now: () => start,
          invites: invites,
        );
        addTearDown(membership.dispose);
        expect(await membership.refresh(), isTrue);
        expect(membership.inviteExpiresAt, isNull);
        final reopened = FlareMembership(
          _Store(),
          entitlementStorage: storage,
          now: () => start,
        );
        addTearDown(reopened.dispose);
        await reopened.loadCached();
        expect(reopened.isPremium, isTrue);
        expect(reopened.inviteExpiresAt, isNull);
      },
    );
  }

  // Local build 2133 persisted the same v1 record for an imported promotion
  // and a confirmed invite. Never infer a grant just from the old RC flag.
  for (final revoked in [false, true]) {
    test(
      '2133 v1 needs confirmed regular access (revoked: $revoked)',
      () async {
        final storage = _MemoryStorage();
        final end = revoked ? null : inviteEnd.toIso8601String();
        storage.values['flare.membership.entitlement.v1'] = jsonEncode({
          'appUserId': _account,
          'expiresAt': end,
          'promotional': true,
          'inviteExpiresAt': end,
        });
        final promotion = MembershipSnapshot(
          _account,
          inviteEnd,
          promotional: true,
        );
        final store = _Store()
          ..legacy = promotion
          ..remote = () async => promotion;
        final invites = _Invites()
          ..reply = (result: InviteResult.inactive, expiresAt: null);
        final membership = FlareMembership(
          store,
          entitlementStorage: storage,
          now: () => start,
          invites: invites,
        );
        addTearDown(membership.dispose);
        await membership.loadCached();
        expect(membership.isPremium, !revoked);
        expect(await membership.refresh(), isFalse);
        invites.reply = (result: InviteResult.alreadyMember, expiresAt: null);
        expect(await membership.refresh(), isTrue);
        expect(membership.inviteExpiresAt, isNull);
        final reopened = FlareMembership(
          _Store(),
          entitlementStorage: storage,
          now: () => start,
        );
        addTearDown(reopened.dispose);
        expect(await reopened.refresh(), isTrue);
        expect(reopened.inviteExpiresAt, isNull);
      },
    );
  }

  testWidgets('a late SDK cache cannot undo a newer inactive decision', (
    tester,
  ) async {
    final gate = Completer<MembershipSnapshot?>();
    final store = _Store()
      ..pendingLegacy = gate
      ..remote = () async => const MembershipSnapshot(_account, null);
    final membership = FlareMembership(
      store,
      entitlementStorage: _MemoryStorage(),
      now: () => start,
    );
    try {
      final refresh = membership.refresh();
      await tester.pump();
      await tester.pump(const Duration(seconds: 4));
      expect(store.refreshes, 1);
      expect(await refresh, isFalse);
      gate.complete(MembershipSnapshot(_account, inviteEnd));
      await tester.pump();
      expect(membership.isPremium, isFalse);
    } finally {
      membership.dispose();
    }
  });

  test(
    'inconsistent cached deadlines cannot extend an expired invite',
    () async {
      final storage = _MemoryStorage();
      final expired = start.subtract(const Duration(seconds: 1));
      storage.values['flare.membership.entitlement.v1'] = jsonEncode({
        'appUserId': _account,
        'expiresAt': inviteEnd.toIso8601String(),
        'promotional': true,
        'inviteExpiresAt': expired.toIso8601String(),
      });
      final membership = FlareMembership(
        _Store()
          ..legacy = MembershipSnapshot(_account, inviteEnd, promotional: true),
        entitlementStorage: storage,
        now: () => start,
      );
      addTearDown(membership.dispose);
      expect(await membership.refresh(), isFalse);
      expect(membership.activeAppUserId, isNull);
    },
  );

  testWidgets('migration cannot hold startup on an unresponsive disk', (
    tester,
  ) async {
    final gate = Completer<void>();
    final storage = _MemoryStorage()..delayWrite = gate;
    final membership = FlareMembership(
      _Store()..legacy = MembershipSnapshot(_account, inviteEnd),
      entitlementStorage: storage,
      now: () => start,
    );
    try {
      var ready = false;
      final loading = membership.loadCached().then((_) => ready = true);
      await tester.pump();
      await tester.pump(const Duration(seconds: 4));
      expect(ready, isTrue);
      expect(membership.isPremium, isTrue);
      membership.rejectPremium();
      gate.complete();
      await loading;
      await tester.pump();
      expect(membership.isPremium, isFalse);
      final reopened = FlareMembership(
        _Store()..legacy = MembershipSnapshot(_account, inviteEnd),
        entitlementStorage: storage,
        now: () => start,
      );
      try {
        await reopened.loadCached();
        expect(reopened.isPremium, isFalse);
      } finally {
        reopened.dispose();
      }
    } finally {
      if (!gate.isCompleted) gate.complete();
      membership.dispose();
    }
  });

  test(
    'known invite hydrates before the pending request and survives restart',
    () async {
      final storage = _MemoryStorage();
      final requested = Completer<void>();
      final response = Completer<MembershipSnapshot>();
      final store = _Store()
        ..legacy = MembershipSnapshot(
          _account,
          inviteEnd,
          promotional: true,
          inviteExpiresAt: inviteEnd,
        )
        ..remote = () {
          requested.complete();
          return response.future;
        };
      final original = FlareMembership(
        store,
        entitlementStorage: storage,
        now: () => start,
      );
      addTearDown(original.dispose);

      expect(storage.values, isEmpty);
      final refresh = original.refresh();
      await requested.future;
      expect(original.isPremium, isTrue);
      expect(original.activeAppUserId, _account);
      expect(original.inviteExpiresAt, inviteEnd);
      expect(original.inviteExpiresAt!.difference(start).inDays, 3);

      response.completeError(Exception('Network unavailable'));
      expect(await refresh, isTrue);
      expect(storage.values, isNotEmpty);

      final offline = _Store();
      final reopened = FlareMembership(
        offline,
        entitlementStorage: storage,
        now: () => start,
      );
      addTearDown(reopened.dispose);
      await reopened.loadCached();
      expect(offline.refreshes, 0);
      expect(reopened.isPremium, isTrue);
      expect(reopened.inviteExpiresAt, original.inviteExpiresAt);
      expect(
        reopened.inviteExpiresAt!.difference(start),
        original.inviteExpiresAt!.difference(start),
      );
    },
  );

  test(
    'redemption does not wait for RC or trust a late empty response',
    () async {
      final blocked = Completer<MembershipSnapshot>();
      final store = _Store()..remote = () => blocked.future;
      final invites = _Invites()
        ..onRedeem = () {
          expect(store.refreshes, 0);
        }
        ..redemption = (result: InviteResult.active, expiresAt: inviteEnd);
      final storage = _MemoryStorage();
      final membership = FlareMembership(
        store,
        invites: invites,
        entitlementStorage: storage,
        now: () => start,
        refreshTimeout: const Duration(seconds: 5),
      );
      addTearDown(membership.dispose);
      final result = await membership
          .redeemInvite('ABCD2345')
          .timeout(
            const Duration(seconds: 1),
            onTimeout: () => InviteResult.unavailable,
          );
      blocked.complete(const MembershipSnapshot(_account, null));
      await Future<void>.delayed(Duration.zero);
      expect(result, InviteResult.active);
      expect(membership.busy, isFalse);
      expect(invites.redeemed, [_account]);
      expect(store.refreshes, 1);
      expect(membership.inviteExpiresAt, inviteEnd);
      final reopened = FlareMembership(
        _Store(),
        entitlementStorage: storage,
        now: () => start,
      );
      addTearDown(reopened.dispose);
      await reopened.loadCached();
      expect(reopened.inviteExpiresAt, inviteEnd);
    },
  );

  test(
    'RC outage allows redemption and Worker revocation survives restart',
    () async {
      final store = _Store();
      final invites = _Invites()
        ..redemption = (result: InviteResult.active, expiresAt: inviteEnd);
      final storage = _MemoryStorage();
      final membership = FlareMembership(
        store,
        invites: invites,
        entitlementStorage: storage,
        now: () => start,
      );
      addTearDown(membership.dispose);
      expect(await membership.redeemInvite('ABCD2345'), InviteResult.active);
      expect(await membership.refresh(), isTrue);
      store.remote = () async => const MembershipSnapshot(_account, null);
      expect(await membership.refresh(), isTrue);
      expect(membership.inviteExpiresAt, inviteEnd);
      store.remote = null;
      invites.reply = (result: InviteResult.inactive, expiresAt: null);
      expect(await membership.refresh(), isFalse);
      final reopened = FlareMembership(
        _Store(),
        entitlementStorage: storage,
        now: () => start,
      );
      addTearDown(reopened.dispose);
      await reopened.loadCached();
      expect(reopened.isPremium, isFalse);
    },
  );

  test(
    'active_invite recovers a lost grant through status while RC is offline',
    () async {
      final invites = _Invites()
        ..redemption = (result: InviteResult.activeInvite, expiresAt: null)
        ..reply = (result: InviteResult.active, expiresAt: inviteEnd);
      final membership = FlareMembership(
        _Store(),
        invites: invites,
        now: () => start,
      );
      addTearDown(membership.dispose);
      expect(await membership.redeemInvite('ABCD2345'), InviteResult.active);
      expect(invites.redeemed, [_account]);
      expect(membership.inviteExpiresAt, inviteEnd);
    },
  );

  test('changed identity cannot inherit a pending redemption', () async {
    final store = _Store()
      ..remote = () async => const MembershipSnapshot(_account, null);
    final invites = _Invites()
      ..onRedeem = () {
        store.userId = 'other';
      }
      ..redemption = (result: InviteResult.active, expiresAt: inviteEnd);
    final membership = FlareMembership(
      store,
      invites: invites,
      now: () => start,
    );
    addTearDown(membership.dispose);
    expect(await membership.redeemInvite('ABCD2345'), InviteResult.unavailable);
    expect(membership.isPremium, isFalse);
  });

  test('Worker-confirmed redemption saves the exact invite expiry', () async {
    final storage = _MemoryStorage();
    final store = _Store()
      ..remote = () async => const MembershipSnapshot(_account, null);
    final invites = _Invites()
      ..redemption = (result: InviteResult.active, expiresAt: inviteEnd);
    final membership = FlareMembership(
      store,
      entitlementStorage: storage,
      now: () => start,
      invites: invites,
    );
    addTearDown(membership.dispose);

    expect(await membership.redeemInvite('ABCD2345'), InviteResult.active);
    expect(store.refreshes, 1);
    expect(membership.inviteExpiresAt, inviteEnd);

    final restarted = FlareMembership(
      _Store(),
      entitlementStorage: storage,
      now: () => start,
    );
    addTearDown(restarted.dispose);
    expect(await restarted.refresh(), isTrue);
    expect(restarted.inviteExpiresAt, inviteEnd);
  });

  testWidgets('offline entitlement expires at the cached timestamp', (
    tester,
  ) async {
    var now = start;
    const remaining = Duration(seconds: 10);
    final expiration = start.add(remaining);
    final store = _Store()
      ..legacy = MembershipSnapshot(
        _account,
        expiration,
        promotional: true,
        inviteExpiresAt: expiration,
      );
    final membership = FlareMembership(
      store,
      entitlementStorage: _MemoryStorage(),
      now: () => now,
    );
    try {
      await membership.loadCached();
      expect(membership.inviteExpiresAt, expiration);
      expect(await membership.refresh(), isTrue);
      var notifications = 0;
      membership.addListener(() => notifications++);

      now = expiration.subtract(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 9));
      expect(membership.isPremium, isTrue);
      expect(notifications, 0);

      now = expiration;
      await tester.pump(const Duration(seconds: 1));
      expect(membership.isPremium, isFalse);
      expect(membership.inviteExpiresAt, isNull);
      expect(notifications, 1);
    } finally {
      membership.dispose();
    }
  });

  test(
    'confirmed inactive store response prevents stale migration on restart',
    () async {
      final storage = _MemoryStorage();
      final stale = MembershipSnapshot(_account, inviteEnd, promotional: true);
      final store = _Store()
        ..legacy = stale
        ..remote = () async => const MembershipSnapshot(_account, null);
      final first = FlareMembership(
        store,
        entitlementStorage: storage,
        now: () => start,
      );
      addTearDown(first.dispose);

      await first.loadCached();
      expect(first.isPremium, isTrue);
      expect(await first.refresh(), isFalse);
      expect(first.activeAppUserId, isNull);

      final reopened = FlareMembership(
        _Store()..legacy = stale,
        entitlementStorage: storage,
        now: () => start,
      );
      addTearDown(reopened.dispose);

      await reopened.loadCached();
      expect(reopened.isPremium, isFalse);
      expect(reopened.inviteExpiresAt, isNull);
    },
  );

  testWidgets('refresh timeout preserves a previously known expiry', (
    tester,
  ) async {
    const timeout = Duration(seconds: 2);
    final response = Completer<MembershipSnapshot>();
    final store = _Store()
      ..legacy = MembershipSnapshot(
        _account,
        inviteEnd,
        promotional: true,
        inviteExpiresAt: inviteEnd,
      )
      ..remote = () => response.future;
    final membership = FlareMembership(
      store,
      entitlementStorage: _MemoryStorage(),
      now: () => start,
      refreshTimeout: timeout,
    );
    try {
      await membership.loadCached();
      bool? result;
      final refresh = membership.refresh().then((active) => result = active);
      await tester.pump();
      expect(result, isNull);
      expect(store.refreshes, 1);

      await tester.pump(timeout);
      expect(result, isTrue);
      expect(await refresh, isTrue);
      expect(membership.inviteExpiresAt, inviteEnd);

      response.complete(const MembershipSnapshot(_account, null));
      await tester.pump();
      expect(membership.inviteExpiresAt, inviteEnd);
    } finally {
      membership.dispose();
    }
  });

  test(
    'paid purchase survives restart and a later store response corrects expiry',
    () async {
      var now = start;
      final storage = _MemoryStorage();
      final longerExpiry = start.add(const Duration(days: 8));
      final correctedExpiry = start.add(const Duration(days: 3));
      final connected = FlareMembership(
        _Store()..purchased = MembershipSnapshot(_account, longerExpiry),
        entitlementStorage: storage,
        now: () => now,
      );
      addTearDown(connected.dispose);
      expect(await connected.purchase(MembershipTerm.annual), isTrue);
      expect(connected.inviteExpiresAt, isNull);

      now = start.add(const Duration(days: 2));
      final reopened = FlareMembership(
        _Store()
          ..remote = () async => MembershipSnapshot(_account, correctedExpiry),
        entitlementStorage: storage,
        now: () => now,
      );
      addTearDown(reopened.dispose);
      await reopened.loadCached();
      expect(reopened.isPremium, isTrue);
      expect(reopened.inviteExpiresAt, isNull);
      expect(await reopened.refresh(), isTrue);

      final fresh = FlareMembership(
        _Store(),
        entitlementStorage: storage,
        now: () => now,
      );
      addTearDown(fresh.dispose);
      now = correctedExpiry.subtract(const Duration(seconds: 1));
      await fresh.loadCached();
      expect(fresh.isPremium, isTrue);
      now = correctedExpiry;
      expect(fresh.isPremium, isFalse);
      expect(reopened.isPremium, isFalse);
      expect(now.isBefore(longerExpiry), isTrue);
    },
  );

  test(
    'another store identity cannot reuse an old cached entitlement',
    () async {
      final storage = _MemoryStorage();
      final existing = MembershipSnapshot(
        _account,
        inviteEnd,
        promotional: true,
      );
      final original = FlareMembership(
        _Store()..legacy = existing,
        entitlementStorage: storage,
        now: () => start,
      );
      addTearDown(original.dispose);
      await original.loadCached();
      expect(original.isPremium, isTrue);
      expect(storage.values, isNotEmpty);

      final reopened = FlareMembership(
        _Store()
          ..userId = 'member-2'
          ..legacy = existing,
        entitlementStorage: storage,
        now: () => start,
      );
      addTearDown(reopened.dispose);
      await reopened.loadCached();
      expect(reopened.isPremium, isFalse);
      expect(reopened.activeAppUserId, isNull);
    },
  );

  test(
    'Worker unavailability preserves known invite expiry, inactive clears it',
    () async {
      final storage = _MemoryStorage();
      final promotional = MembershipSnapshot(
        _account,
        inviteEnd,
        promotional: true,
      );
      final invites = _Invites();
      final membership = FlareMembership(
        _Store()
          ..legacy = promotional.withInviteExpiry(inviteEnd)
          ..remote = () async => promotional,
        entitlementStorage: storage,
        now: () => start,
        invites: invites,
      );
      addTearDown(membership.dispose);
      await membership.loadCached();
      expect(membership.inviteExpiresAt, inviteEnd);
      expect(await membership.refresh(), isTrue);
      expect(membership.inviteExpiresAt, inviteEnd);

      invites.reply = (result: InviteResult.inactive, expiresAt: null);
      expect(await membership.refresh(), isFalse);
      expect(membership.inviteExpiresAt, isNull);

      // Another reconciliation can still see the old RC promotion.
      expect(await membership.refresh(), isFalse);
      invites.reply = (result: InviteResult.unavailable, expiresAt: null);
      expect(await membership.refresh(), isFalse);

      // The older RC snapshot still advertises the promotion.
      final reopened = FlareMembership(
        _Store()..legacy = promotional,
        entitlementStorage: storage,
        now: () => start,
      );
      addTearDown(reopened.dispose);
      await reopened.loadCached();
      expect(reopened.isPremium, isFalse);
    },
  );

  test(
    'offline resume preserves paid access only until original expiry',
    () async {
      var now = start;
      final store = _Store()
        ..remote = () async => MembershipSnapshot(_account, inviteEnd);
      final membership = FlareMembership(store, now: () => now);
      addTearDown(membership.dispose);
      expect(await membership.refresh(), isTrue);

      store.remote = null;
      expect(await membership.refresh(), isTrue);
      expect(membership.activeAppUserId, _account);
      now = inviteEnd;
      expect(membership.isPremium, isFalse);
      expect(membership.activeAppUserId, isNull);
    },
  );

  test(
    'confirmed invite revocation overrides a stale store promotion',
    () async {
      final store = _Store()
        ..remote = () async =>
            MembershipSnapshot(_account, inviteEnd, promotional: true);
      final invites = _Invites()
        ..reply = (result: InviteResult.active, expiresAt: inviteEnd);
      final membership = FlareMembership(
        store,
        now: () => start,
        invites: invites,
      );
      addTearDown(membership.dispose);
      expect(await membership.refresh(), isTrue);
      expect(membership.inviteExpiresAt, inviteEnd);

      invites.reply = (result: InviteResult.inactive, expiresAt: null);
      expect(await membership.refresh(), isFalse);
      expect(membership.activeAppUserId, isNull);
      invites.reply = (result: InviteResult.unavailable, expiresAt: null);
      expect(await membership.refresh(), isFalse);
    },
  );

  test('stale store expiry cannot shorten a Worker-confirmed invite', () async {
    var now = start;
    var storeEnd = inviteEnd;
    final store = _Store()
      ..remote = () async =>
          MembershipSnapshot(_account, storeEnd, promotional: true);
    final invites = _Invites()
      ..reply = (result: InviteResult.active, expiresAt: inviteEnd);
    final membership = FlareMembership(store, now: () => now, invites: invites);
    addTearDown(membership.dispose);
    expect(await membership.refresh(), isTrue);
    expect(membership.inviteExpiresAt, inviteEnd);

    storeEnd = start.add(const Duration(hours: 1));
    invites.reply = (result: InviteResult.unavailable, expiresAt: null);
    expect(await membership.refresh(), isTrue);
    expect(membership.inviteExpiresAt, inviteEnd);
    now = storeEnd;
    expect(membership.isPremium, isTrue);
    now = inviteEnd;
    expect(membership.isPremium, isFalse);
  });

  test(
    'an invite expiring during lookup cannot restore a longer promotion',
    () async {
      var now = start;
      final store = _Store()
        ..remote = () async =>
            MembershipSnapshot(_account, inviteEnd, promotional: true);
      final invites = _Invites()
        ..reply = (result: InviteResult.active, expiresAt: inviteEnd);
      final membership = FlareMembership(
        store,
        now: () => now,
        invites: invites,
      );
      addTearDown(membership.dispose);
      expect(await membership.refresh(), isTrue);

      now = start.add(const Duration(hours: 1));
      invites.reply = (result: InviteResult.active, expiresAt: now);
      expect(await membership.refresh(), isFalse);
      expect(membership.activeAppUserId, isNull);
    },
  );
}
