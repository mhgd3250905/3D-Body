import 'package:flare/control/flare_membership.dart';
import 'package:flare/data/local_state_storage.dart';
import 'package:flare/platform/flare_revenuecat.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'Android migrates the SDK cache through SharedPreferences on upgrade',
    () async {
      const purchases = MethodChannel('purchases_flutter');
      const memberships = MethodChannel('dev.mhgd.flare/membership');
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      const id = 'legacy-install';
      var now = DateTime.utc(2026, 12, 11, 12);
      final end = now.add(const Duration(days: 3, hours: 2));
      var hasLegacyCache = true;
      final membershipCalls = <String>[];

      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      SharedPreferences.setMockInitialValues({});
      messenger.setMockMethodCallHandler(purchases, (call) async {
        return switch (call.method) {
          'setLogLevel' || 'setupPurchases' => null,
          'getAppUserID' => id,
          _ => throw StateError('Unexpected SDK call: ${call.method}'),
        };
      });
      messenger.setMockMethodCallHandler(memberships, (call) async {
        membershipCalls.add(call.method);
        expect(call.arguments, {'appUserId': id});
        if (call.method == 'cachedMembership') {
          return !hasLegacyCache
              ? null
              : {
                  'appUserId': id,
                  'expiresAtMs': end.millisecondsSinceEpoch,
                  'promotional': true,
                };
        }
        expect(call.method, 'refreshMembership');
        throw PlatformException(code: 'unavailable');
      });
      addTearDown(() {
        debugDefaultTargetPlatformOverride = null;
        messenger.setMockMethodCallHandler(purchases, null);
        messenger.setMockMethodCallHandler(memberships, null);
      });

      FlareMembership controller() => FlareMembership(
        FlareRevenueCat('test-public-key'),
        entitlementStorage: SharedPreferencesLocalStateStorage(),
        now: () => now,
      );

      final upgraded = controller();
      addTearDown(upgraded.dispose);
      await upgraded.loadCached();
      expect(membershipCalls, ['cachedMembership']);
      expect(upgraded.isPremium, isTrue);
      expect(upgraded.inviteExpiresAt, isNull);
      expect(await upgraded.refresh(), isTrue);

      hasLegacyCache = false;
      final reopened = controller();
      addTearDown(reopened.dispose);
      await reopened.loadCached();
      expect(membershipCalls, ['cachedMembership', 'refreshMembership']);
      expect(reopened.isPremium, isTrue);
      expect(reopened.inviteExpiresAt, isNull);
      now = end;
      expect(reopened.isPremium, isFalse);
    },
  );
}
