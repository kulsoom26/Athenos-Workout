import 'dart:developer';

import 'package:bo_sand/models/subscription_model.dart';
import 'package:bo_sand/models/user_model.dart';
import 'package:bo_sand/utils/app_colors.dart';
import 'package:bo_sand/utils/app_strings.dart';
import 'package:bo_sand/utils/app_styles.dart';
import 'package:bo_sand/views/screens/bottom_navbar/controller/bottom_navbar_controller.dart';
import 'package:bo_sand/views/screens/setup/controller/setup_controller.dart';
import 'package:bo_sand/web_services/auth_services.dart';
import 'package:bo_sand/web_services/purchase_api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PricingController extends GetxController {
  final RxList<SubscriptionPlan> fetchedSubscriptions =
      <SubscriptionPlan>[].obs;
  final RxBool isLoaded = true.obs;
  final AuthService _service = AuthService();
  UserModel currentUser = UserModel.empty();
  final RxBool isButtonEnabled = false.obs;
  final RxInt selectedIndex = 0.obs;
  @override
  void onInit() {
    super.onInit();
    _loadUserAndFetchOffers();
  }

  Future<void> _loadUserAndFetchOffers() async {
    isLoaded(false);
    await _loadUser();
    await fetchOffers();
    isLoaded(true);
  }

  Future<void> _loadUser() async {
    final user = await _service.getUserFromSession();
    if (user is UserModel) {
      currentUser = user;
      log("User Loaded: ${currentUser.email}");
    }
  }

  Future<void> fetchOffers() async {
    final offerings = await PurchaseApi.fetchOffers();

    if (offerings.isEmpty) {
      // Get.snackbar("Error!", 'No subscription plans found',
      //     backgroundColor: kPrimaryColor, colorText: kButtonTextColor);
      isLoaded(false);
      return;
    }

    final allPackages =
        offerings.expand((offering) => offering.availablePackages).toList();
    log(allPackages.toString());
    fetchedSubscriptions.assignAll(allPackages.map((pkg) {
      final product = pkg.storeProduct;
      final productId = product.identifier;
       print(product);
      String title =
          product.title.replaceAll(" (Athenos Gym & Fitness Workout)", "");
      String description = product.description;

      if (productId.contains("premium_plan:premium-15-monthly")) {
        title = "Premium Plan";
        description = "Full access for just £16.99 (£1.42/month)";
      }
      if (productId.contains("monthly_15")) {
        title = "Premium Plan";
        description = "Full access for just £16.99 (£1.42/month)";
      }

      return SubscriptionPlan(
        title: title,
        description: description,
        price: product.price,
        priceString: product.priceString,
        productId: productId,
      );
    }).toList());
  }

  Future<void> purchaseSelectedPackage(BuildContext context) async {
    final selectedPackage = fetchedSubscriptions[selectedIndex.value];

    try {
      if (currentUser.userId.isNotEmpty) {
        await PurchaseApi.configureUser(currentUser.userId);
      }

      final offerings = await PurchaseApi.fetchOffers();

      if (offerings.isEmpty) {
        Get.snackbar("Error", "No offerings found.",
            backgroundColor: Colors.red, colorText: Colors.white);
        return;
      }

      final allPackages = offerings.expand((o) => o.availablePackages).toList();

      final packageToPurchase = allPackages.firstWhereOrNull(
        (pkg) => pkg.storeProduct.identifier == selectedPackage.productId,
      );

      if (packageToPurchase == null) {
        Get.snackbar("Package Not Found", "Selected package is unavailable.",
            backgroundColor: Colors.orange, colorText: Colors.white);
        return;
      }

      final success = await PurchaseApi.purchasePackage(packageToPurchase);

      if (success) {
        showSuccessDialog(context);
      } else {}
    } catch (e) {
      log("Purchase Error: $e");
      Get.snackbar("Error", "Something went wrong: $e",
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  void showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        Future.delayed(const Duration(seconds: 2), () async {
          BottomNavbarController cont = Get.put(BottomNavbarController());

          cont.stopRefreshTimer();
          await cont.startTokenRefreshTimer();
          SetupController cont1 = Get.put(SetupController());
          await cont1.assignProgramAndUpdateProfile();
          Get.offAllNamed(kBottomNavbarScreenRoute);
        });

        return AlertDialog(
          backgroundColor: kSecondaryColor,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.check_circle, color: kPrimaryColor, size: 60),
              const SizedBox(height: 16),
              Text(
                "Success!!",
                style: AppStyles.headingTextStyle().copyWith(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Payment done successfully.",
                textAlign: TextAlign.center,
                style: AppStyles.headingTextStyle().copyWith(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w500,
                  color: kWhiteColor,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
