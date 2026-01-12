

import 'package:purchases_flutter/purchases_flutter.dart';

class PurchaseApi {
  static const _apiKey = "goog_ObdqoFMqIyMaAPWHVZNRexBcGUR";

  static Future<void> initPlatformState() async {
    await Purchases.setLogLevel(LogLevel.debug);
    await Purchases.configure(PurchasesConfiguration(_apiKey));
  }

  static Future<Package?> getBuyPackage() async {
    final offerings = await Purchases.getOfferings();
    final offering = offerings.current;
    if (offering == null) return null;

    return offering.availablePackages.first;
  }
  //
  // ElevatedButton(
  // onPressed: () async {
  // final package = await getBuyPackage();
  // if (package == null) return;
  //
  // await Purchases.purchasePackage(package);
  // },
  // child: const Text('Buy Now'),
  // );
}

