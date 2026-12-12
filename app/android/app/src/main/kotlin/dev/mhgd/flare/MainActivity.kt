package dev.mhgd.flare

import com.revenuecat.purchases.CacheFetchPolicy
import com.revenuecat.purchases.CustomerInfo
import com.revenuecat.purchases.Purchases
import com.revenuecat.purchases.PurchasesError
import com.revenuecat.purchases.PurchasesErrorCode
import com.revenuecat.purchases.Store
import com.revenuecat.purchases.VerificationResult
import com.revenuecat.purchases.interfaces.ReceiveCustomerInfoCallback
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    private var membershipChannel: MethodChannel? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        membershipChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "dev.mhgd.flare/membership",
        ).also { channel ->
            channel.setMethodCallHandler { call, result ->
                val policy = when (call.method) {
                    "cachedMembership" -> CacheFetchPolicy.CACHE_ONLY
                    "refreshMembership" -> CacheFetchPolicy.FETCH_CURRENT
                    else -> {
                        result.notImplemented()
                        return@setMethodCallHandler
                    }
                }
                readMembership(call.argument<String>("appUserId"), policy, result)
            }
        }
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        membershipChannel?.setMethodCallHandler(null)
        membershipChannel = null
        super.cleanUpFlutterEngine(flutterEngine)
    }

    private fun readMembership(
        expectedId: String?,
        policy: CacheFetchPolicy,
        result: MethodChannel.Result,
    ) {
        if (expectedId.isNullOrEmpty() || !Purchases.isConfigured) {
            result.error("unavailable", null, null)
            return
        }
        val purchases = Purchases.sharedInstance
        if (purchases.appUserID != expectedId) {
            result.error("identity_changed", null, null)
            return
        }
        val cacheOnly = policy == CacheFetchPolicy.CACHE_ONLY
        purchases.getCustomerInfo(policy, object : ReceiveCustomerInfoCallback {
            override fun onReceived(customerInfo: CustomerInfo) {
                if (purchases.appUserID != expectedId) {
                    result.error("identity_changed", null, null)
                    return
                }
                // FETCH_CURRENT can fall back to a local Play calculation on a server error.
                when (customerInfo.entitlements.verification) {
                    VerificationResult.VERIFIED_ON_DEVICE, VerificationResult.FAILED -> {
                        if (cacheOnly) result.success(null)
                        else result.error("unavailable", null, null)
                        return
                    }
                    else -> Unit
                }
                val entitlement = customerInfo.entitlements.active["premium"]
                val expiresAtMs = entitlement?.expirationDate?.time
                if (entitlement != null && expiresAtMs == null) {
                    result.error("unavailable", null, null)
                    return
                }
                result.success(
                    mapOf(
                        "appUserId" to expectedId,
                        "expiresAtMs" to expiresAtMs,
                        "promotional" to (entitlement?.store == Store.PROMOTIONAL),
                    ),
                )
            }

            override fun onError(error: PurchasesError) {
                if (purchases.appUserID != expectedId) {
                    result.error("identity_changed", null, null)
                } else if (cacheOnly && error.code == PurchasesErrorCode.CustomerInfoError) {
                    result.success(null)
                } else {
                    result.error("unavailable", null, null)
                }
            }
        })
    }
}
