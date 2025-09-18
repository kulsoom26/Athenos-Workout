import 'dart:developer';

import 'package:bo_sand/models/response_model.dart';
import 'package:bo_sand/utils/session_management/session_management.dart';
import 'package:bo_sand/utils/session_management/session_token_keys.dart';
import 'package:bo_sand/web_services/http_request_client.dart';
import 'package:bo_sand/web_services/web_urls.dart';

class ProfileServices {
  ProfileServices._();

  static final ProfileServices _instance = ProfileServices._();

  factory ProfileServices() {
    return _instance;
  }

  final HTTPRequestClient _client = HTTPRequestClient();
  final SessionManagement _sessionManagement = SessionManagement();

  Future<dynamic> updateProfile({required Map<String, dynamic> body}) async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);
        log("Requested for update: $body");

    ResponseModel responseModel = await _client.customRequest(
      'PUT',
      url: WebUrls.kUpdateProfileUrl,
      requestBody: body,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    log("$responseModel", name: "Update Profile");

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return responseModel.data;
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<dynamic> getMyProfile() async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);

    try {
      ResponseModel responseModel = await _client.customRequest(
        'GET',
        url: WebUrls.kGetUserProfileUrl,
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log("$responseModel", name: "Get My Profile");

      if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
        return responseModel.data['data']['user'];
      }

      return responseModel.data["message"] ?? responseModel.statusDescription;
    } catch (e) {
      log("Error fetching profile: $e", name: "Get My Profile Error");
      return "Failed to fetch profile";
    }
  }
}
