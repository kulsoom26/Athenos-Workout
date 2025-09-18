class WebUrls extends _BaseUrl {
  WebUrls._();

  static const String kSignUpUrl = "${_BaseUrl._kBaseUrl}/auth/signup";
  static const String kSignInUrl = "${_BaseUrl._kBaseUrl}/auth/signin";
  static const String kForgotPasswordOTPUrl =
      "${_BaseUrl._kBaseUrl}/auth/forgotPassword";
  static const String kRefreshTokenUrl =
      "${_BaseUrl._kBaseUrl}/auth/refreshToken";
  static const String kVerifyOTPUrl =
      "${_BaseUrl._kBaseUrl}/auth/forgotPassword/VerifyEmail";
  static const String kCreatePasswordUrl =
      "${_BaseUrl._kBaseUrl}/auth/createPassword";
  static const String kUpdateProfileUrl =
      "${_BaseUrl._kBaseUrl}/user/profile";
    static const String kGetUserProfileUrl =
      "${_BaseUrl._kBaseUrl}/user/profile";
  static const String kAssignProgramUrl =
      "${_BaseUrl._kBaseUrl}/user/programs/assign";
  static const String kGetProgramUrl =
      "${_BaseUrl._kBaseUrl}/user/programs";
  static const String kGetUserAssignedProgramUrl =
      "${_BaseUrl._kBaseUrl}/user/programs/my";
   static const String kStartDayUrl =
      "${_BaseUrl._kBaseUrl}/user/programs/start-day";
    static const String kStartOverProgramUrl =
      "${_BaseUrl._kBaseUrl}/user/programs/start-over";
  static const String kCompleteSetUrl =
      "${_BaseUrl._kBaseUrl}/user/programs/complete-set";
   static const String kRemoveSetUrl =
      "${_BaseUrl._kBaseUrl}/user/programs/remove-set";
    static const String kAddSetUrl =
      "${_BaseUrl._kBaseUrl}/user/programs/add-set";
  static const String kDeleteExerciseUrl =
      "${_BaseUrl._kBaseUrl}/user/programs/remove-exercise";
   static const String kSwapExerciseUrl =
      "${_BaseUrl._kBaseUrl}/user/programs/swap-exercise";
    static const String kCompleteDayUrl =
      "${_BaseUrl._kBaseUrl}/user/programs/complete-day";
  static const String kSwitchProgramUrl =
      "${_BaseUrl._kBaseUrl}/user/programs/";
   static const String kCreateProgramUrl =
      "${_BaseUrl._kBaseUrl}/user/programs";
    static const String kGetUserRecordUrl =
      "${_BaseUrl._kBaseUrl}/user/records";
   static const String kGetWorkoutSummaryUrl =
      "${_BaseUrl._kBaseUrl}/user/workoutsummary";
     static const String kGetExercisesUrl =
      "${_BaseUrl._kBaseUrl}/user/exercises";
   static const String kGetSpecificExerciseUrl =
      "${_BaseUrl._kBaseUrl}/user/exercises/";
    static const String kGetExerciseRecordUrl =
      "${_BaseUrl._kBaseUrl}/user/exercises/";
   static const String kAddExerciseUrl =
      "${_BaseUrl._kBaseUrl}/user/exercises";
    static const String kAddNoteExerciseUrl =
      "${_BaseUrl._kBaseUrl}/user/exercises/";
    static const String kDeleteAccountUrl =
      "${_BaseUrl._kBaseUrl}/user/me";
  
}

abstract class _BaseUrl {
  static const String _kBaseUrl = 'https://backend.athenos.app';
}