import 'dart:io';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class RevenueCatService {
  static const _appleApiKey = 'appl_api_key_placeholder';
  static const _googleApiKey = 'goog_api_key_placeholder';

  Future<void> init(String appUserId) async {
    await Purchases.setLogLevel(LogLevel.debug);

    late PurchasesConfiguration configuration;
    if (Platform.isAndroid) {
      configuration = PurchasesConfiguration(_googleApiKey)..appUserID = appUserId;
    } else if (Platform.isIOS) {
      configuration = PurchasesConfiguration(_appleApiKey)..appUserID = appUserId;
    }

    await Purchases.configure(configuration);
  }

  Future<bool> checkPremiumStatus() async {
    try {
      final customerInfo = await Purchases.getCustomerInfo();
      return customerInfo.entitlements.all['premium']?.isActive ?? false;
    } on PlatformException catch (_) {
      return false;
    }
  }

  Future<List<Package>> getOfferings() async {
    try {
      final offerings = await Purchases.getOfferings();
      if (offerings.current != null && offerings.current!.availablePackages.isNotEmpty) {
        return offerings.current!.availablePackages;
      }
      return [];
    } on PlatformException catch (_) {
      return [];
    }
  }

  Future<bool> purchasePackage(Package package) async {
    try {
      final customerInfo = await Purchases.purchasePackage(package);
      return customerInfo.entitlements.all['premium']?.isActive ?? false;
    } on PlatformException catch (_) {
      return false;
    }
  }
}
