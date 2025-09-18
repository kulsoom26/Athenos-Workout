import 'package:bo_sand/utils/app_images.dart';
import 'package:bo_sand/utils/app_strings.dart';
import 'package:bo_sand/utils/app_styles.dart';
import 'package:bo_sand/utils/session_management/session_management.dart';
import 'package:bo_sand/utils/session_management/session_token_keys.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final SessionManagement _sessionManagement = SessionManagement();
  late final bool isRemeber;
  @override
  void initState() {
    super.initState();
    getIsRemember();
    Future.delayed(const Duration(seconds: 2), () {
      if (isRemeber == true) {
          Get.offNamed(kBottomNavbarScreenRoute);
        
      } else {
          Get.offNamed(kRegisterScreenRoute);
  
      }
    });
  }

  getIsRemember() async {
    isRemeber = await _sessionManagement.getBoolSession(
        tokenKey: SessionTokenKeys.kIsRememberMeKey);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
              child: Image.asset(
            kLogo,
            width: getWidth(113),
            height: getHeight(154),
          )),
          SizedBox(
            height: getHeight(19),
          ),
          Center(
            child: Text(
              'ATHENOS',
              style:
                  AppStyles.splashScreenTextStyle().copyWith(letterSpacing: -1),
            ),
          ),
          Center(
            child: Text(
              'WORKOUT',
              style:
                  AppStyles.splashScreenTextStyle().copyWith(letterSpacing: 10),
            ),
          )
        ],
      ),
    );
  }
}
