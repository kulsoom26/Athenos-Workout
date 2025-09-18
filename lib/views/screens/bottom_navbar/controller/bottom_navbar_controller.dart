import 'dart:async';
import 'dart:developer';

import 'package:bo_sand/models/user_model.dart';
import 'package:bo_sand/web_services/auth_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../home/home_screen.dart';

class BottomNavbarController extends GetxController {
  var selectedIndex = 0.obs;
  final AuthService _service = AuthService();
  Rx<UserModel> currentUser = Rx<UserModel>(UserModel.empty());
  void updateIndex(int index) {
    selectedIndex.value = index;
  }

  Timer? _refreshTimer;
  Future<void> startTokenRefreshTimer() async{
    _refreshToken();

    _refreshTimer = Timer.periodic(const Duration(minutes: 5), (timer) {
      _refreshToken();
    });
  }

  void _refreshToken() async {
    try {
      await _service.refreshAuthToken();
      _service.getUserFromSession().then((onValue) {
        if (onValue is UserModel) {
          currentUser.value = onValue;
        }
      });
      log("✅ Token refreshed successfully");
    } catch (e) {
      log("❌ Error refreshing token: $e");
    }
  }
  void stopRefreshTimer() {
    _refreshTimer?.cancel();
  }

  RxMap<String, dynamic> screenArguments = RxMap<String, dynamic>({});

  void updateScreenArguments(Map<String, dynamic> args) {
    screenArguments.value = args;
  }

  HomeScreen buildHomeScreenWithArgs() {
    final Map<String, dynamic> args = {
      'gender': Get.arguments?['gender'],
      'noOfDays': Get.arguments?['noOfDays'],
      'goal': Get.arguments?['goal'],
      'mainFocus': Get.arguments?['mainFocus'],
    };
    return HomeScreen(
      key: const Key('HomeScreen'),
      arguments: args,
    );
  }
}
