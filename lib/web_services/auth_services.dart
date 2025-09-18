import 'dart:convert';
import 'dart:developer';

import 'package:bo_sand/models/response_model.dart';
import 'package:bo_sand/utils/session_management/session_management.dart';
import 'package:bo_sand/utils/session_management/session_token_keys.dart';
import 'package:bo_sand/views/screens/bottom_navbar/controller/bottom_navbar_controller.dart';
import 'package:bo_sand/web_services/http_request_client.dart';
import 'package:bo_sand/web_services/web_urls.dart';
import 'package:get/get.dart';
import 'package:purchases_flutter/purchases_flutter.dart';

import '../models/user_model.dart';

class AuthService {
  AuthService._();

  static final AuthService _instance = AuthService._();

  factory AuthService() {
    return _instance;
  }

  final HTTPRequestClient _client = HTTPRequestClient();
  final SessionManagement _sessionManagement = SessionManagement();

  Future<dynamic> signUpUser({required UserModel userModel}) async {
    ResponseModel responseModel = await _client.customRequest(
      'POST',
      url: WebUrls.kSignUpUrl,
      requestBody: userModel.toSignUpJson(),
      requestHeader: {
        'Content-Type': 'application/json',
      },
    );
    log("signUpUser==================> $responseModel");
    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      await _sessionManagement.saveSession(
        tokenKey: SessionTokenKeys.kUserTokenKey,
        tokenValue: responseModel.data["data"]["authToken"],
      );
      await _sessionManagement.saveSession(
        tokenKey: SessionTokenKeys.kRefreshTokenKey,
        tokenValue: responseModel.data["data"]["refreshToken"],
      );
      await _sessionManagement.saveSession(
        tokenKey: SessionTokenKeys.kUserModelKey,
        tokenValue: jsonEncode(responseModel.data["data"]["user"]),
      );
      return UserModel.fromJson(responseModel.data["data"]["user"]);
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> signInUser(
      {required String email, required String password}) async {
    ResponseModel responseModel = await _client.customRequest(
      'POST',
      url: WebUrls.kSignInUrl,
      requestBody: {
        "email": email,
        "password": password,
      },
      requestHeader: {
        'Content-Type': 'application/json',
      },
    );
    log("signInUser==================> $responseModel");
    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      await _sessionManagement.saveSession(
        tokenKey: SessionTokenKeys.kUserTokenKey,
        tokenValue: responseModel.data["data"]["authToken"],
      );
      await _sessionManagement.saveSession(
        tokenKey: SessionTokenKeys.kRefreshTokenKey,
        tokenValue: responseModel.data["data"]["refreshToken"],
      );
      await _sessionManagement.saveSession(
        tokenKey: SessionTokenKeys.kUserModelKey,
        tokenValue: jsonEncode(responseModel.data["data"]["user"]),
      );

      log("user data is -----------${responseModel.data['data']}");
      return UserModel.fromJson(responseModel.data["data"]["user"]);
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> forgotPassword({
    required String email,
  }) async {
    ResponseModel responseModel = await _client.customRequest(
      'POST',
      url: WebUrls.kForgotPasswordOTPUrl,
      requestBody: {
        "email": email,
      },
      requestHeader: {
        'Content-Type': 'application/json',
      },
    );
    log("forgotPassword==================> $responseModel");
    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return true;
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> verifyOTP(
      {required String email, required String otp}) async {
    ResponseModel responseModel = await _client.customRequest(
      'POST',
      url: WebUrls.kVerifyOTPUrl,
      requestBody: {
        "email": email,
        "otp": otp,
      },
      requestHeader: {
        'Content-Type': 'application/json',
      },
    );
    log("verifyOTP==================> $responseModel");
    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return true;
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> createNewPassword(
      {required String email, required String newPassword}) async {
    ResponseModel responseModel = await _client.customRequest(
      'POST',
      url: WebUrls.kCreatePasswordUrl,
      requestBody: {
        "email": email,
        "password": newPassword,
      },
      requestHeader: {
        'Content-Type': 'application/json',
      },
    );
    log("createNewPassword==================> $responseModel");
    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return true;
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> getUserFromSession() async {
    var result = await _sessionManagement.getSessionToken(
      tokenKey: SessionTokenKeys.kUserModelKey,
    );
    log("getUserFromSession======>$result");
    if (result.isNotEmpty) {
      return UserModel.fromJson(jsonDecode(result));
    }
  }

  Future<dynamic> refreshAuthToken() async {
    final token = await _sessionManagement.getSessionToken(
      tokenKey: SessionTokenKeys.kUserTokenKey,
    );
    final token1 = await _sessionManagement.getSessionToken(
      tokenKey: SessionTokenKeys.kRefreshTokenKey,
    );
    print(token1);
    ResponseModel responseModel = await _client.customRequest(
      'PUT',
      url: WebUrls.kRefreshTokenUrl,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      requestBody: {"refreshToken": token1},
    );

    log("refreshAuthToken==================> $responseModel");

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      await _sessionManagement.saveSession(
        tokenKey: SessionTokenKeys.kUserTokenKey,
        tokenValue: responseModel.data["data"]["authToken"],
      );
      await _sessionManagement.saveSession(
        tokenKey: SessionTokenKeys.kRefreshTokenKey,
        tokenValue: responseModel.data["data"]["refreshToken"],
      );
      await _sessionManagement.saveSession(
        tokenKey: SessionTokenKeys.kUserModelKey,
        tokenValue: jsonEncode(responseModel.data["data"]["user"]),
      );
      return UserModel.fromJson(responseModel.data["data"]["user"]);
    }

    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> deleteAccount() async {
    ResponseModel responseModel = await _client.customRequest(
      'DELETE',
      url: WebUrls.kDeleteAccountUrl,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization':
            'Bearer ${await _sessionManagement.getSessionToken(tokenKey: SessionTokenKeys.kUserTokenKey)}',
      },
    );

    log("deleteAccount==================> $responseModel");

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      await _sessionManagement.removeSession(
          token: SessionTokenKeys.kUserTokenKey);
      await _sessionManagement.removeSession(
          token: SessionTokenKeys.kUserTokenKey);
      await _sessionManagement.removeSession(
          token: SessionTokenKeys.kUserModelKey);
      await _sessionManagement.removeSession(
          token: SessionTokenKeys.kUserDataKey);
      await _sessionManagement.removeSession(
          token: SessionTokenKeys.kIsRememberMeKey);
      Get.find<BottomNavbarController>().stopRefreshTimer();
      await Purchases.logOut();

      return responseModel.data["message"] ??
          "Account has been deleted successfully";
    }

    return responseModel.data["message"] ?? responseModel.statusDescription;
  }
}
