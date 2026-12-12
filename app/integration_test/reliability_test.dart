// On a dedicated device without a Flare installation:
// flutter test integration_test/reliability_test.dart -d <device>
// If Flare is installed, build with a distinct application ID first. The
// default debug and release IDs match. Never replace a user's installation.
// Only the test's own prefixed preference keys are written and removed.
import 'package:flare/control/flare_membership.dart';
import 'package:flare/control/learning_store.dart';
import 'package:flare/data/catalog.dart';
import 'package:flare/data/flare_shared_library.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ugk_trainer_runtime/engine.dart' as sdk;

class _DeviceStorage implements LocalStateStorage {
  final _storage = SharedPreferencesLocalStateStorage();
  final _prefix = 'reliability.${DateTime.now().microsecondsSinceEpoch}.';
  final _written = <String>{};

  @override
  Future<String?> read(String key) => _storage.read('$_prefix$key');

  @override
  Future<void> write(String key, String value) async {
    _written.add('$_prefix$key');
    await _storage.write('$_prefix$key', value);
  }

  Future<void> reload() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.reload();
  }

  Future<void> cleanUp() async {
    final preferences = await SharedPreferences.getInstance();
    for (final key in _written) {
      expect(await preferences.remove(key), isTrue);
    }
    await preferences.reload();
    expect(_written.where(preferences.containsKey), isEmpty);
  }
}

// The device provides the storage. No transaction or account is needed.
class _Store implements MembershipStore, CachedMembershipStore {
  static const user = 'test-member';
  MembershipSnapshot? next;

  @override
  Future<String> currentAppUserId() async => user;

  @override
  Future<MembershipSnapshot?> cachedMembership() async => null;

  @override
  Future<MembershipSnapshot> refresh() async =>
      next ?? (throw Exception('Offline'));

  @override
  Future<List<MembershipOffer>> offers() => throw UnsupportedError('offers');

  @override
  Future<MembershipSnapshot?> purchase(MembershipTerm term) =>
      throw UnsupportedError('purchase');

  @override
  Future<MembershipSnapshot> restore() => throw UnsupportedError('restore');
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('SDK history and queued edits survive native reload', (
    tester,
  ) async {
    final storage = _DeviceStorage();
    addTearDown(storage.cleanUp);
    final catalog = await Catalog.load();
    final shared = await FlareShared.load();
    final authored = catalog
        .plansForMuscle('adductors')
        .singleWhere((p) => p.tier == 1);
    final plan = shared.authoredPlan(authored, catalog, 'A');
    final phases = shared.sessionBuilder().phases(plan);
    final elapsed = phases.fold(0.0, (sum, phase) => sum + phase.seconds);
    final engine = sdk.SessionEngine(phases)..update(elapsed + 1);
    final now = DateTime.now();
    final result = sdk.SessionRecorder(
      plan: plan,
      totalExercises: plan.items.length,
      startedAt: now.subtract(Duration(seconds: elapsed.ceil())),
    ).finish(engine, activeSeconds: elapsed);
    expect(result.full, isTrue);
    final work = result.items.fold(
      0,
      (sum, item) => sum + item.activeSeconds.round(),
    );
    expect(work, greaterThan(0));

    Future<LearningStore> open() async {
      await storage.reload();
      final store = LearningStore(
        catalog: catalog,
        storage: storage,
        now: () => now,
      );
      addTearDown(store.dispose);
      await store.initialize();
      return store;
    }

    final first = await open();
    await first.saveTrainerSession(result);
    final drills = [catalog.drills.first.id];
    final created = await Future.wait([
      first.createRoutine('one', drills),
      first.createRoutine('two', drills),
    ]);
    final one = created.first!.id;
    final two = created.last!.id;
    expect(one, isNot(two));
    final reopened = await open();
    expect(reopened.routines, hasLength(2));
    await reopened.saveTrainerSession(result);
    expect(await reopened.updateRoutine(one, name: 'edited'), isTrue);
    expect(await reopened.deleteRoutine(two), isTrue);
    final verified = await open();
    expect(verified.routines.single.id, one);
    expect(verified.routines.single.name, 'edited');
    expect(verified.trainerSessions.single.sessionId, result.sessionId);
    expect(verified.activity, hasLength(result.items.length));
    expect(verified.totalActiveSeconds, work);
    debugPrint(
      'Flare reliability: ${result.items.length} items, $work seconds, one edited routine',
    );
  });

  testWidgets('offline access ends at expiry or an earlier revocation', (
    tester,
  ) async {
    final storage = _DeviceStorage();
    addTearDown(storage.cleanUp);
    var now = DateTime.utc(2026, 12, 12);
    final expiry = now.add(const Duration(hours: 1));
    final store = _Store()..next = MembershipSnapshot(_Store.user, expiry);

    Future<FlareMembership> open() async {
      await storage.reload();
      final member = FlareMembership(
        store,
        entitlementStorage: storage,
        now: () => now,
      );
      addTearDown(member.dispose);
      await member.loadCached();
      return member;
    }

    final online = await open();
    expect(await online.refresh(), isTrue);
    store.next = null;
    final offline = await open();
    expect(offline.isPremium, isTrue);
    expect(await offline.refresh(), isTrue);
    now = expiry;
    expect((await open()).isPremium, isFalse);

    final renewed = await open();
    store.next = MembershipSnapshot(
      _Store.user,
      expiry.add(const Duration(days: 1)),
    );
    expect(await renewed.refresh(), isTrue);
    store.next = const MembershipSnapshot(_Store.user, null);
    expect(await renewed.refresh(), isFalse);
    store.next = null;
    expect((await open()).isPremium, isFalse);
    debugPrint('Flare reliability: offline, expiry and revocation verified');
  });
}
