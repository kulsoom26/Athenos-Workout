import 'dart:developer';

import 'package:bo_sand/models/response_model.dart';
import 'package:bo_sand/utils/session_management/session_management.dart';
import 'package:bo_sand/utils/session_management/session_token_keys.dart';
import 'package:bo_sand/web_services/http_request_client.dart';
import 'package:bo_sand/web_services/web_urls.dart';

class StatisticsServices {
  StatisticsServices._();

  static final StatisticsServices _instance = StatisticsServices._();

  factory StatisticsServices() {
    return _instance;
  }

  final HTTPRequestClient _client = HTTPRequestClient();
  final SessionManagement _sessionManagement = SessionManagement();

  Future<dynamic> getWorkoutSummary() async {
    try {
      final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey,
      );

      ResponseModel responseModel = await _client.customRequest(
        'GET',
        url: WebUrls.kGetWorkoutSummaryUrl,
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log("$responseModel", name: "Workout Summary");

      if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
        return responseModel.data['data'] ??
            "Workout summary retrieved successfully!";
      } else {
        return responseModel.data['message'] ?? responseModel.statusDescription;
      }
    } catch (e) {
      log("Error fetching workout summary: $e");
      return "Failed to fetch workout summary: $e";
    }
  }
}
