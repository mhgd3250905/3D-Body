import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart' as rc;

import '../control/flare_membership.dart';

class FlareRevenueCat implements MembershipStore, CachedMembershipStore {
  FlareRevenueCat(this.publicKey);

  static const _androidMembership = MethodChannel('dev.mhgd.flare/membership');

  final String publicKey;
  Future<void>? _configuration;
  final _packages = <MembershipTerm, rc.Package>{};

  Future<void> _configure() => _configuration ??= _configureOnce();

  Future<void> _configureOnce() async {
    try {
      if (publicKey.trim().isEmpty) throw StateError('Store unavailable');
      await rc.Purchases.setLogLevel(rc.LogLevel.warn);
      await rc.Purchases.configure(rc.PurchasesConfiguration(publicKey));
    } on Object {
      _configuration = null;
      throw const MembershipStoreUnavailable();
    }
  }

  @override
  Future<String> currentAppUserId() async {
    await _configure();
    final id = await rc.Purchases.appUserID;
    if (id.isEmpty) throw const MembershipStoreUnavailable();
    return id;
  }

  Future<MembershipSnapshot> _snapshot(String uid, rc.CustomerInfo info) async {
    if (await currentAppUserId() != uid ||
        info.entitlements.verification ==
            rc.VerificationResult.verifiedOnDevice ||
        info.entitlements.verification == rc.VerificationResult.failed) {
      throw const MembershipStoreUnavailable();
    }
    final entitlement = info.entitlements.active['premium'];
    if (entitlement == null) return MembershipSnapshot(uid, null);
    final expiration = DateTime.tryParse(entitlement.expirationDate ?? '');
    if (expiration == null) throw const MembershipStoreUnavailable();
    return MembershipSnapshot(
      uid,
      expiration,
      promotional: entitlement.store == rc.Store.promotional,
    );
  }

  @override
  Future<MembershipSnapshot?> cachedMembership() async {
    if (defaultTargetPlatform != TargetPlatform.android) return null;
    return _readAndroidMembership(cacheOnly: true);
  }

  @override
  Future<MembershipSnapshot> refresh() async {
    if (defaultTargetPlatform == TargetPlatform.android) {
      final snapshot = await _readAndroidMembership(cacheOnly: false);
      if (snapshot == null) throw const MembershipStoreUnavailable();
      return snapshot;
    }
    final id = await currentAppUserId();
    await rc.Purchases.invalidateCustomerInfoCache();
    return _snapshot(id, await rc.Purchases.getCustomerInfo());
  }

  Future<MembershipSnapshot?> _readAndroidMembership({
    required bool cacheOnly,
  }) async {
    final id = await currentAppUserId();
    final data = await _androidMembership.invokeMapMethod<String, Object?>(
      cacheOnly ? 'cachedMembership' : 'refreshMembership',
      {'appUserId': id},
    );
    if (await currentAppUserId() != id) {
      throw const MembershipStoreUnavailable();
    }
    if (data == null) return null;
    if (data case {
      'appUserId': final String responseId,
      'expiresAtMs': final int? expiresAt,
      'promotional': final bool promotional,
    } when responseId == id) {
      return MembershipSnapshot(
        id,
        expiresAt == null
            ? null
            : DateTime.fromMillisecondsSinceEpoch(expiresAt, isUtc: true),
        promotional: promotional,
      );
    }
    throw const MembershipStoreUnavailable();
  }

  @override
  Future<List<MembershipOffer>> offers() async {
    await _configure();
    final offering = (await rc.Purchases.getOfferings()).current;
    _packages.clear();
    if (offering?.identifier != 'default') return const [];
    final plans = [
      (MembershipTerm.monthly, offering?.monthly),
      (MembershipTerm.annual, offering?.annual),
    ];
    final usesAppStore = defaultTargetPlatform == TargetPlatform.iOS;
    final eligible = usesAppStore
        ? await _eligibleIosTrials([
            for (final (_, package) in plans)
              if (package != null &&
                  _iosTrialDays(package.storeProduct) != null)
                package.storeProduct.identifier,
          ])
        : const <String>{};
    final result = <MembershipOffer>[];
    for (final (term, package) in plans) {
      if (package == null) continue;
      final product = package.storeProduct;
      final trialDays = usesAppStore
          ? (eligible.contains(product.identifier)
                ? _iosTrialDays(product)
                : null)
          : _playTrialDays(product);
      _packages[term] = package;
      result.add(
        MembershipOffer(
          term: term,
          price: product.price,
          currency: product.currencyCode,
          localizedPrice: product.priceString,
          localizedMonthlyPrice: product.pricePerMonthString,
          trialDays: trialDays,
        ),
      );
    }
    return result;
  }

  int? _iosTrialDays(rc.StoreProduct product) {
    final intro = product.introductoryPrice;
    if (intro == null || intro.price != 0) return null;
    return _trialDays(
      intro.periodUnit,
      intro.periodNumberOfUnits,
      intro.cycles,
    );
  }

  int? _playTrialDays(rc.StoreProduct product) {
    final phase = product.defaultOption?.freePhase;
    final period = phase?.billingPeriod;
    if (period == null || phase?.price.amountMicros != 0) return null;
    final cycles = phase?.billingCycleCount;
    return _trialDays(
      period.unit,
      period.value,
      cycles != null && cycles > 0 ? cycles : 1,
    );
  }

  int? _trialDays(rc.PeriodUnit unit, int value, int cycles) {
    if (value <= 0 || cycles <= 0) return null;
    return switch (unit) {
      rc.PeriodUnit.day => value * cycles,
      rc.PeriodUnit.week => value * cycles * 7,
      // Calendar months and years do not have fixed lengths in days.
      _ => null,
    };
  }

  Future<Set<String>> _eligibleIosTrials(List<String> ids) async {
    if (ids.isEmpty) return const {};
    try {
      final eligibility =
          await rc.Purchases.checkTrialOrIntroductoryPriceEligibility(ids);
      return {
        for (final entry in eligibility.entries)
          if (entry.value.status ==
              rc.IntroEligibilityStatus.introEligibilityStatusEligible)
            entry.key,
      };
    } on Exception {
      return const {};
    }
  }

  @override
  Future<MembershipSnapshot?> purchase(MembershipTerm term) async {
    final id = await currentAppUserId();
    final package = _packages[term];
    if (package == null) throw const MembershipStoreUnavailable();
    try {
      final result = await rc.Purchases.purchase(
        rc.PurchaseParams.package(package),
      );
      return _snapshot(id, result.customerInfo);
    } on PlatformException catch (error) {
      if (rc.PurchasesErrorHelper.getErrorCode(error) ==
          rc.PurchasesErrorCode.purchaseCancelledError) {
        return null;
      }
      throw const MembershipStoreUnavailable();
    }
  }

  @override
  Future<MembershipSnapshot> restore() async {
    final id = await currentAppUserId();
    return _snapshot(id, await rc.Purchases.restorePurchases());
  }
}

class MembershipStoreUnavailable implements Exception {
  const MembershipStoreUnavailable();
}
