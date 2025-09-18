import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
class PurchaseApi {

  static final _apiKey = dotenv.env['ANDROID_KEY']!;
  static final _iosApiKey = dotenv.env['IOS_KEY']!;
  static final _configuration = PurchasesConfiguration(_iosApiKey);
  static Future init() async {
    if(Platform.isAndroid){
      await Purchases.setDebugLogsEnabled(true);
      await Purchases.setup(_apiKey);
    }
    if(Platform.isIOS){
      await Purchases.configure(_configuration);
    }
    
  }

  static Future<void> configureUser(String userId) async {
    await Purchases.logIn(userId);
  }

  static Future<List<Offering>> fetchOffers() async{
    try{
      final offerings = await Purchases.getOfferings();
      final current = offerings.current;
      return current == null ? []:[current];
    } on PlatformException {
      return [];
    }
  }

  static Future<bool> purchasePackage (Package package) async {
    try{
      await Purchases.purchasePackage(package);
      return true;
    } catch (e){
      return false;
    }
  }
}