import 'dart:convert';
import 'dart:developer';

import 'package:bo_sand/models/program_model.dart';
import 'package:bo_sand/models/response_model.dart';
import 'package:bo_sand/models/user_program_model.dart';
import 'package:bo_sand/utils/session_management/session_management.dart';
import 'package:bo_sand/utils/session_management/session_token_keys.dart';
import 'package:bo_sand/web_services/http_request_client.dart';
import 'package:bo_sand/web_services/web_urls.dart';

class ProgramServices {
  ProgramServices._();

  static final ProgramServices _instance = ProgramServices._();

  factory ProgramServices() {
    return _instance;
  }

  final HTTPRequestClient _client = HTTPRequestClient();
  final SessionManagement _sessionManagement = SessionManagement();

  Future<dynamic> assignProgram({required Map<String, dynamic> body}) async {
    final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey);

    ResponseModel responseModel = await _client.customRequest(
      'POST',
      url: WebUrls.kAssignProgramUrl,
      requestBody: body,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    log("$responseModel", name: "Assign Program");

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return responseModel.data;
    }
    return responseModel.data["message"] ?? responseModel.statusDescription;
  }

  Future<UserProgramModel?> getUserAssignedProgram() async {
    try {
      final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey,
      );

      ResponseModel responseModel = await _client.customRequest(
        'GET',
        url: WebUrls.kGetUserAssignedProgramUrl,
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
        if (responseModel.data is Map<String, dynamic>) {
          final programData = responseModel.data['data']?['program'];
          if (programData != null && programData is Map<String, dynamic>) {
            log(UserProgramModel.fromJson(programData).toJson().toString(),
                name: "Get User Program");
            return UserProgramModel.fromJson(programData);
          } else if (programData != null && programData is String) {
            return UserProgramModel.fromJson(jsonDecode(programData));
          }
        }

        log("No program found: ${responseModel.statusDescription}");
        return null;
      }

      log("Failed to fetch program: ${responseModel.statusDescription}");
      return null;
    } catch (e) {
      log("Error fetching program: $e");
      return null;
    }
  }

  Future<List<ProgramModel>?> getPrograms() async {
    try {
      final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey,
      );

      ResponseModel responseModel = await _client.customRequest(
        'GET',
        url: WebUrls.kGetProgramUrl,
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
        if (responseModel.data is Map<String, dynamic>) {
          final programData = responseModel.data['data']?['programs'];

          if (programData != null &&
              programData is List &&
              programData.isNotEmpty) {
            return programData.map((e) => ProgramModel.fromJson(e)).toList();
          }
        }

        log("No program found: ${responseModel.statusDescription}");
        return null;
      }

      log("Failed to fetch program: ${responseModel.statusDescription}");
      return null;
    } catch (e) {
      log("Error fetching program: $e");
      return null;
    }
  }

  Future<dynamic> startDay() async {
    try {
      final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey,
      );

      ResponseModel responseModel = await _client.customRequest(
        'POST',
        url: WebUrls.kStartDayUrl,
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log("$responseModel", name: "Start Day");

      if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
        return responseModel.data['data']?['day'] ?? "New day started!";
      } else {
        return responseModel.data['message'] ?? responseModel.statusDescription;
      }
    } catch (e) {
      log("Error starting day: $e");
      return "Failed to start day: $e";
    }
  }

  Future<dynamic> completeSet({
  required int dayIndex,
  required int exerciseIndex,
  required int setIndex,
  double? weight,
  int? reps,
  int? min,
  double? distance, // ✅ added
}) async {
  try {
    final token = await _sessionManagement.getSessionToken(
      tokenKey: SessionTokenKeys.kUserTokenKey,
    );

    Map<String, dynamic> body = {
      'dayIndex': dayIndex,
      'exerciseIndex': exerciseIndex,
      'setIndex': setIndex,
      if (weight != null) 'weight': weight,
      if (reps != null) 'reps': reps,
      if (min != null) 'min': min,
      if (distance != null) 'distance': distance, // ✅ added
    };

    ResponseModel responseModel = await _client.customRequest(
      'POST',
      url: WebUrls.kCompleteSetUrl,
      requestBody: body,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    log("$responseModel", name: "Complete Set");

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return responseModel.data['data'] ?? "Set completed successfully!";
    } else {
      return responseModel.data['message'] ?? responseModel.statusDescription;
    }
  } catch (e) {
    log("Error completing set: $e");
    return "Failed to complete set: $e";
  }
}


  Future<dynamic> addSet({
    required int dayIndex,
    required int exerciseIndex,
  }) async {
    try {
      final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey,
      );

      Map<String, dynamic> body = {
        'dayIndex': dayIndex,
        'exerciseIndex': exerciseIndex,
      };

      ResponseModel responseModel = await _client.customRequest(
        'POST',
        url: WebUrls.kAddSetUrl,
        requestBody: body,
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log("$responseModel", name: "Add Set");

      if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
        return responseModel.data['data'] ?? "Set added successfully!";
      } else {
        return responseModel.data['message'] ?? responseModel.statusDescription;
      }
    } catch (e) {
      log("Error adding set: $e");
      return "Failed to add set: $e";
    }
  }

  Future<dynamic> removeSet({
    required int dayIndex,
    required int exerciseIndex,
  }) async {
    try {
      final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey,
      );

      Map<String, dynamic> body = {
        'dayIndex': dayIndex,
        'exerciseIndex': exerciseIndex,
      };

      ResponseModel responseModel = await _client.customRequest(
        'DELETE',
        url: WebUrls.kRemoveSetUrl,
        requestBody: body,
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log("$responseModel", name: "Remove Set");

      if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
        return responseModel.data['data'] ?? "Set removed successfully!";
      } else {
        return responseModel.data['message'] ?? responseModel.statusDescription;
      }
    } catch (e) {
      log("Error removing set: $e");
      return "Failed to remove set: $e";
    }
  }

  Future<dynamic> completeDay({
    required int dayIndex,
  }) async {
    try {
      final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey,
      );

      Map<String, dynamic> body = {
        'dayIndex': dayIndex,
      };

      ResponseModel responseModel = await _client.customRequest(
        'POST',
        url: WebUrls.kCompleteDayUrl,
        requestBody: body,
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log("$responseModel", name: "Complete Day");

      if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
        return responseModel.data['data'] ?? "Day Completed successfully!";
      } else {
        return responseModel.data['message'] ?? responseModel.statusDescription;
      }
    } catch (e) {
      log("Error completing day: $e");
      return "Failed to complete day: $e";
    }
  }

  Future<String> startOverProgram() async {
    try {
      final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey,
      );

      if (token.isEmpty) {
        return "User not authenticated. Please log in again.";
      }
      ResponseModel responseModel = await _client.customRequest(
        'POST',
        url: WebUrls.kStartOverProgramUrl,
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log("$responseModel", name: "Start Over Program");
      if (responseModel.statusCode >= 200 && responseModel.statusCode < 300) {
        return responseModel.data?['message'] ??
            "✅ Program restarted successfully!";
      } else if (responseModel.statusCode == 401) {
        return "🔒 Session expired. Please log in again.";
      } else if (responseModel.statusCode == 500) {
        return "💥 Server error. Please try again later.";
      } else {
        return responseModel.data?['message'] ?? "⚠️ Something went wrong!";
      }
    } catch (e) {
      log("🚨 Error starting over program: $e");
      return "Failed to restart program: $e";
    }
  }

  Future<dynamic> createProgram({required Map<String, dynamic> body}) async {
    try {
      final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey,
      );

      ResponseModel responseModel = await _client.customRequest(
        'POST',
        url: WebUrls.kCreateProgramUrl,
        requestBody: body,
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log("$responseModel", name: "Create Program");

      if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
        return responseModel.data['data'] ?? "Program created successfully!";
      } else {
        return responseModel.data['message'] ?? responseModel.statusDescription;
      }
    } catch (e) {
      log("Error creating program: $e");
      return "Failed to create program: $e";
    }
  }

  Future<dynamic> switchProgram({
  required String programId,
}) async {
  try {
    final token = await _sessionManagement.getSessionToken(
      tokenKey: SessionTokenKeys.kUserTokenKey,
    );

    ResponseModel responseModel = await _client.customRequest(
      'PUT',
      url: '${WebUrls.kSwitchProgramUrl}$programId',
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    log("$responseModel", name: "Switch Program");

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return responseModel.data['data']['message'] ?? "Program has been switched successfully!";
    } else {
      return responseModel.data['message'] ?? responseModel.statusDescription;
    }
  } catch (e) {
    log("Error switching program: $e");
    return "Failed to switch program: $e";
  }
}

}
