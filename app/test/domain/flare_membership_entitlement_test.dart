import 'dart:async';

import 'package:flare/control/flare_invites.dart';
import 'package:flare/control/flare_membership.dart';
import 'package:flare/data/local_state_storage.dart';
import 'package:flutter_test/flutter_test.dart';

const _account = 'member-1';

class _MemoryStorage implements LocalStateStorage {
  final values = <String, String>{};

  @override
  Future<String?> read(String key) async => values[key];

  @override
  Future<void> write(String key, String value) async => values[key] = value;
}

class _Store implements MembershipStore, CachedMembershipStore {
  String userId = _account;
  MembershipSnapshot? legacy;
  MembershipSnapshot? purchased;
  Future<MembershipSnapshot> Function()? remote;
  int refreshes = 0;

  @override
  Future<String> currentAppUserId() async => userId;

  @override
  Future<MembershipSnapshot?> cachedMembership() async => legacy;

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
  Future<MembershipSnapshot> restore() => throw UnimplementedError();
}

class _Invites implements MembershipInvites {
  InviteReply reply = (result: InviteResult.unavailable, expiresAt: null);
  InviteReply? redemption;

  @override
  Future<InviteReply> status(String appUserId) async => reply;

  @override
  Future<InviteReply> redeem(String appUserId, String code) async =>
      redemption ?? (result: InviteResult.unavailable, expiresAt: null);

  @override
  void close() {}
}

void main() {
  final start = DateTime.utc(2026, 12, 11, 6);
  final inviteEnd = start.add(const Duration(days: 3, hours: 4, seconds: 7));

  test(
    'legacy promotion hydrates before the pending request and survives restart',
    () async {
      final storage = _MemoryStorage();
      final requested = Completer<void>();
      final response = Completer<MembershipSnapshot>();
      final store = _Store()
        ..legacy = MembershipSnapshot(_account, inviteEnd, promotional: true)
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
      ..legacy = MembershipSnapshot(_account, expiration, promotional: true);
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
      ..legacy = MembershipSnapshot(_account, inviteEnd, promotional: true)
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
          ..legacy = promotional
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
}
