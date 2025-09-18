import 'dart:io';

import 'package:bo_sand/utils/app_strings.dart';
import 'package:bo_sand/views/custom_widgets/custom_header.dart';
import 'package:bo_sand/views/screens/setup/controller/setup_controller.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_styles.dart';
import 'package:bo_sand/views/screens/pricing/controller/pricing_controller.dart';

class PricingScreen extends GetView<PricingController> {
  const PricingScreen({super.key});

  @override
Widget build(BuildContext context) {
  return SafeArea(
    child: Scaffold(
      backgroundColor: kScaffoldColor,
      appBar: const CustomAppBar(title: 'Subscription'),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: getWidth(25)),
        child: SingleChildScrollView(
          child: Obx(() => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: getHeight(60)),
                  controller.fetchedSubscriptions.isEmpty
                      ? Center(
                          child: Text(
                            "No subscriptions found!!",
                            style: AppStyles.logoSubtitleTextStyle(),
                          ),
                        )
                      : const PricingCard(index: 1),
                  SizedBox(height: getHeight(10)),
                  controller.fetchedSubscriptions.isEmpty
                      ? const SizedBox.shrink()
                      : const PricingCard(index: 0),
                  SizedBox(height: getHeight(30)),
                ],
              )),
        ),
      ),
    ),
  );
}

}

class PricingCard extends StatelessWidget {
  final int index;

  const PricingCard({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    PricingController controller = Get.put(PricingController());

    return Obx(() {
      if (!controller.isLoaded.value) {
        return const Center(
          child: CircularProgressIndicator(
            color: kPrimaryColor,
          ),
        );
      }
      final pricingPlans = [
        {
          'title': 'Free Trial Program',
          'color': kSecondaryColor,
          'textColor': kWhiteColor,
          'description': [
            'Access to one basic workout program',
            'No access to exercise library',
            'No tracking of progress',
            'No custom program creation',
          ],
          'button': 'Start Free Trial'
        },
        {
          'title': controller.fetchedSubscriptions[0].title,
          'price': '${controller.fetchedSubscriptions[0].price}',
          'color': kPrimaryColor,
          'textColor': kSecondaryColor,
          'per': '/ month',
          'description': [
            'Extensive exercise library',
            'Access to specialized programs',
            'Create and customize your own programs',
            'Advanced Progress tracking and analytics'
          ],
          'button': 'Buy Premium Access'
        },
      ];

      var plan = pricingPlans[index];
      return Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 5,
        color: plan['color']! as Color,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (plan.containsKey('price'))
                      const CircleAvatar(
                        backgroundColor: kSecondaryColor,
                        radius: 9,
                      ),
                    SizedBox(width: getWidth(17)),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(plan['title']! as String,
                            style: AppStyles.pricingTextStyle().copyWith(
                                fontSize: 21.sp,
                                color: plan['textColor']! as Color,
                                fontWeight: FontWeight.w600)),
                        if (plan.containsKey('price'))
                          Row(
                            children: [
                              Text('',
                                  style: AppStyles.pricingTextStyle().copyWith(
                                      fontSize: 21.sp,
                                      color: plan['textColor']! as Color,
                                      fontWeight: FontWeight.w600)),
                              Text(plan['price']! as String,
                                  style: AppStyles.pricingTextStyle().copyWith(
                                      fontSize: 22.sp,
                                      color: plan['textColor']! as Color,
                                      fontWeight: FontWeight.w600)),
                              Text(' ${plan['per']! as String} ',
                                  style: AppStyles.pricingTextStyle().copyWith(
                                      fontSize: 16.sp,
                                      color: plan['textColor']! as Color)),
                            ],
                          ),
                      ],
                    ),
                    const Spacer(),
                  ],
                ),
                SizedBox(height: getHeight(12)),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children:
                      List.generate((plan['description']! as List).length, (i) {
                    final description =
                        (plan['description']! as List)[i] as String;
                    final isNegative = description.startsWith('No');
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            isNegative ? Icons.close : Icons.check,
                            color: plan['textColor']! as Color,
                            size: 18,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              description,
                              style: AppStyles.pricingTextStyle().copyWith(
                                  fontSize: 15.sp,
                                  color: plan['textColor']! as Color),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
                SizedBox(height: getHeight(20)),
                Center(
                  child: GestureDetector(
                    onTap: plan['title']! as String == 'Free Trial Program'
                        ? () async {
                            SetupController cont1 = Get.put(SetupController());
                            await cont1.assignProgramAndUpdateProfile();
                            Get.offAllNamed(kBottomNavbarScreenRoute);
                          }
                        : () async {
                            if (Platform.isAndroid) {
                              await controller.purchaseSelectedPackage(context);
                            } else if (Platform.isIOS) {
                              if (controller.fetchedSubscriptions.isNotEmpty) {
                                final selectedPackage = controller
                                    .fetchedSubscriptions[0].productId;
                                try {
                                  await Purchases.purchaseProduct(
                                      selectedPackage);

                                  controller.showSuccessDialog(context);
                                } catch (e) {
                                  print('iOS purchase error: $e');
                                  Get.snackbar(
                                      "Error", "Something went wrong: $e",
                                      backgroundColor: Colors.red,
                                      colorText: Colors.white);
                                }
                              } else {
                                print('No package selected');
                              }
                              print(
                                  controller.fetchedSubscriptions[0].productId);
                            } else {
                              print('Unsupported platform');
                            }
                          },
                    child: Container(
                      width: getWidth(262),
                      height: getHeight(47),
                      decoration: BoxDecoration(
                        border: Border.all(color: kPrimaryColor, width: 1),
                        borderRadius: BorderRadius.circular(31),
                        color: kScaffoldColor,
                      ),
                      child: Center(
                        child: Text(plan['button']! as String,
                            style: AppStyles.pricingTextStyle()
                                .copyWith(fontSize: 17.sp)),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
