import 'package:bo_sand/views/screens/auth/controller/forgot_password_controller.dart';
import 'package:bo_sand/views/screens/auth/controller/login_controller.dart';
import 'package:bo_sand/views/screens/auth/controller/register_controller.dart';
import 'package:bo_sand/views/screens/bottom_navbar/controller/bottom_navbar_controller.dart';
import 'package:bo_sand/views/screens/custom_program/controller/custom_program_controller.dart';
import 'package:bo_sand/views/screens/history/controller/history_controller.dart';
import 'package:bo_sand/views/screens/home/controller/home_controller.dart';
import 'package:bo_sand/views/screens/pricing/controller/pricing_controller.dart';
import 'package:bo_sand/views/screens/profile/controller/profile_controller.dart';
import 'package:bo_sand/views/screens/progress/controller/progress_controller.dart';
import 'package:bo_sand/views/screens/settings/controller/settings_controller.dart';
import 'package:bo_sand/views/screens/setup/controller/setup_controller.dart';
import 'package:bo_sand/views/screens/subscription/controller/subscription_controller.dart';
import 'package:bo_sand/views/screens/tools/controller/tools_controller.dart';
import 'package:bo_sand/views/screens/workout/controller/workout_controller.dart';
import 'package:get/get.dart';


class ScreenBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => LoginController());
    Get.lazyPut(() => RegisterController());
    Get.lazyPut(() => ForgotPasswordController());
    Get.lazyPut(() => SetupController());
    Get.lazyPut(() => PricingController());
    Get.lazyPut(() => HomeController());
    Get.lazyPut(() => SettingsController());
    Get.lazyPut(() => ProfileController());
    Get.lazyPut(() => ToolsController());
    Get.lazyPut(() => WorkoutController());
    Get.lazyPut(() => CustomProgramController());
    Get.lazyPut(() => ProgressController());
    Get.lazyPut(() => HistoryController());
    Get.lazyPut(() => BottomNavbarController());
    Get.lazyPut(() => SubscriptionController());
  }
}
