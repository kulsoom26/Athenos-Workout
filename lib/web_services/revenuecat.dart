
import 'package:bo_sand/models/entitlement.dart';
import 'package:flutter/material.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class RevenueCatProvider extends ChangeNotifier{
  RevenueCatProvider(){
    init();
  }

  Entitlement _entitlement=   Entitlement.free;
  Entitlement get entitlement =>_entitlement;

  Future init() async{
    Purchases.addCustomerInfoUpdateListener((purchaseInfo) async {
      updatePurchaseStatus();
    });
  }

  Future updatePurchaseStatus() async{
    final purchaserInfo = await Purchases.getCustomerInfo();
    final entitlements = purchaserInfo.entitlements.active.values.toList();
    _entitlement = entitlements.isEmpty ? Entitlement.free : Entitlement.subscriptions; 
    notifyListeners(); 
  }

}