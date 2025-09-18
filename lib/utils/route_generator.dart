import 'package:bo_sand/utils/app_strings.dart';
import 'package:bo_sand/utils/screen_bindings.dart';
import 'package:bo_sand/views/screens/auth/forgot_password_screen.dart';
import 'package:bo_sand/views/screens/auth/login_screen.dart';
import 'package:bo_sand/views/screens/auth/otp_verification_screen.dart';
import 'package:bo_sand/views/screens/auth/privacy_policy_screen.dart';
import 'package:bo_sand/views/screens/auth/register_screen.dart';
import 'package:bo_sand/views/screens/auth/reset_password_screen.dart';
import 'package:bo_sand/views/screens/auth/terms_conditions_screen.dart';
import 'package:bo_sand/views/screens/bottom_navbar/bottom_navbar_screen.dart';
import 'package:bo_sand/views/screens/custom_program/custom_program_screen.dart';
import 'package:bo_sand/views/screens/history/history_screen.dart';
import 'package:bo_sand/views/screens/subscription/subscription_screen.dart';
import 'package:bo_sand/views/screens/workout/exercise_details_screen.dart';
import 'package:bo_sand/views/screens/pricing/pricing_screen.dart';
import 'package:bo_sand/views/screens/profile/profile_screen.dart';
import 'package:bo_sand/views/screens/progress/progress_screen.dart';
import 'package:bo_sand/views/screens/settings/our_programs_screen.dart';
import 'package:bo_sand/views/screens/settings/settings_screen.dart';
import 'package:bo_sand/views/screens/setup/setup_screen.dart';
import 'package:bo_sand/views/screens/splash_screen.dart';
import 'package:bo_sand/views/screens/tools/1rm_calculator_screen.dart';
import 'package:bo_sand/views/screens/tools/protein_calculator_screen.dart';
import 'package:bo_sand/views/screens/tools/rpe_chart_screen.dart';
import 'package:bo_sand/views/screens/tools/tools_screen.dart';
import 'package:bo_sand/views/screens/tools/warmup_planner_screen.dart';
import 'package:bo_sand/views/screens/workout/add_exercise_screen.dart';
import 'package:bo_sand/views/screens/workout/record_screen.dart';
import 'package:bo_sand/views/screens/workout/swap_exercise_screen.dart';
import 'package:bo_sand/views/screens/workout/workout_screen.dart';
import 'package:get/get.dart';

import '../views/screens/home/home_screen.dart';

class RouteGenerator {
  static List<GetPage> getPages() {
    return [
      GetPage(
          name: kSplashScreenRoute,
          page: () => const SplashScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kLoginScreenRoute,
          page: () => const LoginScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kRegisterScreenRoute,
          page: () => const RegisterScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kForgotPasswordScreenRoute,
          page: () => const ForgotPasswordScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kSetupScreenRoute,
          page: () => const SetupScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kPricingScreenRoute,
          page: () => const PricingScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kHomeScreenRoute,
          page: () => const HomeScreen(arguments: {},),
          binding: ScreenBindings()),
      GetPage(
          name: kExerciseDetailsScreenRoute,
          page: () => const ExerciseDetailsScreen(),
          binding: ScreenBindings()),
     
      GetPage(
          name: kSettingsScreenRoute,
          page: () => const SettingsScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kProfileScreenRoute,
          page: () => const ProfileScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kToolsScreenRoute,
          page: () => const ToolsScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kRMCalculatorScreenRoute,
          page: () => const RMCalculatorScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kRPECalculatorScreenRoute,
          page: () => const RpeChartScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kWarmUpPlannerScreenRoute,
          page: () => const WarmupPlannerScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kProteinCalculatorScreenRoute,
          page: () => const ProteinCalculatorScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kWorkoutScreenRoute,
          page: () => const WorkoutScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kHistoryScreenRoute,
          page: () => const HistoryScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kCustomProgramScreenRoute,
          page: () => const CustomProgramScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kProgressScreenRoute,
          page: () => const ProgressScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kOtpVerificationScreenRoute,
          page: () => const OtpVerificationScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kResetPasswordScreenRoute,
          page: () => const ResetPasswordScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kTermsScreenRoute,
          page: () => const TermsConditionsScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kPrivacyPolicyScreenRoute,
          page: () => const PrivacyPolicyScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kBottomNavbarScreenRoute,
          page: () => const BottomNavbarScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kSwapExerciseScreenRoute,
          page: () => const SwapExerciseScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kRecordsScreenRoute,
          page: () => const RecordScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kAddNewExerciseScreenRoute,
          page: () => const AddNewExerciseScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kOurProgramScreenRoute,
          page: () => const OurProgramsScreen(),
          binding: ScreenBindings()),
      GetPage(
          name: kSubscriptionScreenRoute,
          page: () => const SubscriptionScreen(),
          binding: ScreenBindings()),
    ];
  }
}


