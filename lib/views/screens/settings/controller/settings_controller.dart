import 'dart:developer';
import 'dart:io';
import 'dart:ui';
import 'package:bo_sand/models/program_model.dart';
import 'package:bo_sand/models/user_model.dart';
import 'package:bo_sand/utils/app_colors.dart';
import 'package:bo_sand/utils/app_images.dart';
import 'package:bo_sand/utils/app_strings.dart';
import 'package:bo_sand/utils/session_management/session_management.dart';
import 'package:bo_sand/utils/session_management/session_token_keys.dart';
import 'package:bo_sand/views/custom_widgets/custom_snackbar.dart';
import 'package:bo_sand/views/screens/bottom_navbar/controller/bottom_navbar_controller.dart';
import 'package:bo_sand/web_services/auth_services.dart';
import 'package:bo_sand/web_services/program_services.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

class SettingsController extends GetxController {
  final AuthService _service = AuthService();
  Rx<UserModel> currentUser = Rx<UserModel>(UserModel.empty());
  RxBool platform = (Platform.isAndroid).obs;
  RxList<Map<String, dynamic>> accountList = <Map<String, dynamic>>[].obs;
  RxBool isDeleting = false.obs;
  void buildAccountList() {
    accountList.value = [
      {
        'title': 'My Profile',
        'image': kUserIcon,
        'onTap': () {
          Get.toNamed(kProfileScreenRoute);
        }
      },
      {
        'title': 'Our Programs',
        'image': kWorkoutIcon,
        'onTap': () {
          if (currentUser.value.paidUser) {
            Get.toNamed(kOurProgramScreenRoute);
          } else {
            Get.toNamed(kSubscriptionScreenRoute);
          }
        }
      },
      {'title': 'Subscription', 'image': kSubscriptionIcon, 'onTap': () {}},
      {'title': 'Contact Us', 'image': kContactIcon, 'onTap': () {}},
      {
        'title': 'Privacy Policy',
        'image': kPrivacyIcon,
        'onTap': () {
          Get.toNamed(kPrivacyPolicyScreenRoute);
        }
      },
      {
        'title': 'Terms Of Use',
        'image': kTermsIcon,
        'onTap': () {
          Get.toNamed(kTermsScreenRoute);
        }
      },
      {'title': 'Logout', 'image': '', 'onTap': () => logout()},
      {'title': 'Deactivate Account', 'image': '', 'onTap': () {}},
    ];
  }

  final SessionManagement _sessionManagement = SessionManagement();
  void logout() async {
    await _sessionManagement.removeSession(
        token: SessionTokenKeys.kUserTokenKey);
    await _sessionManagement.removeSession(
        token: SessionTokenKeys.kUserModelKey);
    await _sessionManagement.removeSession(
        token: SessionTokenKeys.kUserDataKey);
    await _sessionManagement.removeSession(
        token: SessionTokenKeys.kIsRememberMeKey);

    Get.find<BottomNavbarController>().stopRefreshTimer();

    try {
      final purchaserInfo = await Purchases.getCustomerInfo();
      final isAnonymous = purchaserInfo.entitlements.all.isEmpty;
      if (!isAnonymous) {
        await Purchases.logOut();
      }
    } catch (e) {
      print("Purchases logOut skipped or failed: $e");
    }

    Get.offAllNamed(kRegisterScreenRoute);
  }

  RxList<String> daysList = <String>[
    '2 Days',
    '3 Days',
    '4 Days',
    '5 Days',
    '6 Days',
  ].obs;
  RxString selected = '2 Days'.obs;
  RxList<Map<String, dynamic>> programList = <Map<String, dynamic>>[].obs;
  final ProgramServices _programServices = ProgramServices();
  RxList<ProgramModel> userPrograms = <ProgramModel>[].obs;
  RxList<Map<String, dynamic>> filteredPrograms = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;

  String formatTitle(String text) {
    return text
        .replaceAllMapped(
            RegExp(r'([a-z])([A-Z])'), (match) => '${match[1]} ${match[2]}')
        .split(' ')
        .map((word) => word[0].toUpperCase() + word.substring(1).toLowerCase())
        .join(' ');
  }

  String normalizePreference(String pref) {
    switch (pref.trim().toLowerCase()) {
      case 'hypertrophy':
        return 'Hypertrophy';
      case 'Strength':
      case 'build strength':
        return 'Strength';
      case 'shredded':
        return 'Shredded';
      case 'fullbodytoning':
      case 'full body toning':
        return 'FullBodyToning';
      default:
        return 'Custom Program';
    }
  }

  void updateFilteredPrograms() {
    const goalOrder = [
      'Hypertrophy',
      'Strength',
      'Shredded',
      'FullBodyToning',
      'Custom Program',
    ];

    final selectedDay = selected.value.split(' ')[0];

    final filtered =
        programList.where((program) => program['day'] == selectedDay).toList();

    filtered.sort((a, b) {
      int indexA = goalOrder.indexOf(a['normalizedSubtitle']);
      int indexB = goalOrder.indexOf(b['normalizedSubtitle']);

      indexA = indexA == -1 ? goalOrder.length : indexA;
      indexB = indexB == -1 ? goalOrder.length : indexB;

      return indexA.compareTo(indexB);
    });

    filteredPrograms.value = filtered;
  }

  Future<void> fetchProgram() async {
    try {
      isLoading(true);
      var response = await _programServices.getPrograms();

      if (response != null && response.isNotEmpty) {
        userPrograms.value = response;

        programList.value = userPrograms.map((program) {
          Color color;
          final goal = program.gymGoal.trim().toLowerCase();

          switch (goal) {
            case 'shredded':
              color = kPrimaryColor;
              break;
            case 'strength':
              color = kRedColor;
              break;
            case 'buildstrength':
              color = kGreenColor;
              break;
            case 'hypertrophy':
            case 'fullbodytoning':
              color = kBlueColor;
              break;

            default:
              color = kGreenColor;
          }

          final normalizedSubtitle = normalizePreference(program.gymGoal);

          return {
            'title': formatTitle(program.workoutSplit),
            'subtitle': formatTitle(program.gymGoal),
            'id': program.programId,
            'day': program.noOfDays.toString(),
            'color': color,
            'preference': program.workoutPreference, // still kept for other use
            'normalizedSubtitle': normalizedSubtitle,
          };
        }).toList();

        updateFilteredPrograms();
        isLoading(false);
        log(programList.toList().toString());
      } else {
        isLoading(false);
        showCustomSnackbar("Error", "No programs found");
      }
    } catch (e) {
      isLoading(false);
      showCustomSnackbar("Error", e.toString());
      log(e.toString());
    }
  }

  RxBool isSwitchingProgram = false.obs;

  Future<void> switchUserProgram(String programId) async {
    try {
      isSwitchingProgram.value = true;

      var result = await _programServices.switchProgram(programId: programId);

      if (result != null && result is String) {
        showCustomSnackbar("Success", "Program Switched successfully",
            backgroundColor: kGreenColor1);
        Get.offAllNamed(kBottomNavbarScreenRoute);
      } else {
        showCustomSnackbar("Error", result ?? "Failed to switch program");
      }
    } catch (e) {
      showCustomSnackbar("Error", "Something went wrong: $e");
    } finally {
      isSwitchingProgram.value = false;
    }
  }

  @override
  void onInit() async {
    super.onInit();
    _service.getUserFromSession().then((onValue) {
      if (onValue is UserModel) {
        currentUser.value = onValue;
        buildAccountList();
      }
    });
  }

  Future<void> deleteAccount() async {
    String response = await AuthService().deleteAccount();
    log(response);
    Get.offAllNamed(kRegisterScreenRoute);
  }
}
