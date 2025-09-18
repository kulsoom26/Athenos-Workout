import 'dart:developer';

import 'package:bo_sand/models/exercise_model.dart';
import 'package:bo_sand/models/exercise_record_model.dart';
import 'package:bo_sand/models/response_model.dart';
import 'package:bo_sand/utils/session_management/session_management.dart';
import 'package:bo_sand/utils/session_management/session_token_keys.dart';
import 'package:bo_sand/web_services/http_request_client.dart';
import 'package:bo_sand/web_services/web_urls.dart';

class ExerciseServices {
  ExerciseServices._();

  static final ExerciseServices _instance = ExerciseServices._();

  factory ExerciseServices() {
    return _instance;
  }

  final HTTPRequestClient _client = HTTPRequestClient();
  final SessionManagement _sessionManagement = SessionManagement();
  Future<dynamic> removeExercise({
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
        url: WebUrls.kDeleteExerciseUrl,
        requestBody: body,
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log("$responseModel", name: "Remove Exercise");

      if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
        return responseModel.data['data'] ?? "Exercise removed successfully!";
      } else {
        return responseModel.data['message'] ?? responseModel.statusDescription;
      }
    } catch (e) {
      log("Error removing exercise: $e");
      return "Failed to remove exercise: $e";
    }
  }

  Future<List<ExerciseModel>> getExercises() async {
    try {
      final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey,
      );

      ResponseModel responseModel = await _client.customRequest(
        'GET',
        url: WebUrls.kGetExercisesUrl,
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
        List<dynamic> rawData = responseModel.data['data']['exercises'];
        List<ExerciseModel> exercises =
            rawData.map((e) => ExerciseModel.fromJson(e)).toList();

        return exercises;
      } else {
        throw Exception(
            responseModel.data['message'] ?? responseModel.statusDescription);
      }
    } catch (e) {
      log("Error fetching exercises: $e");
      throw Exception("Failed to fetch exercises: $e");
    }
  }

  Future<dynamic> addExercise({
    required String name,
    // required String equipment,
    required String category,
    required String targetMuscleGroup,
  }) async {
    try {
      final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey,
      );

      Map<String, dynamic> body = {
        'name': name,
        // 'equipment': equipment,
        'category': category,
        'targetMuscleGroup': targetMuscleGroup,
      };

      ResponseModel responseModel = await _client.customRequest(
        'POST',
        url: WebUrls.kAddExerciseUrl,
        requestBody: body,
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log("$responseModel", name: "Add Exercise");

      if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
        return responseModel.data['data'] ?? "Exercise added successfully!";
      } else {
        return responseModel.data['message'] ?? responseModel.statusDescription;
      }
    } catch (e) {
      log("Error adding exercise: $e");
      return "Failed to add exercise: $e";
    }
  }

  Future<dynamic> swapExercise({
    required int dayIndex,
    required int exerciseIndex,
    required String exerciseId,
  }) async {
    try {
      final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey,
      );

      Map<String, dynamic> body = {
        'dayIndex': dayIndex,
        'exerciseIndex': exerciseIndex,
        'exerciseId': exerciseId,
      };

      ResponseModel responseModel = await _client.customRequest(
        'PUT',
        url: WebUrls.kSwapExerciseUrl,
        requestBody: body,
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      log("$responseModel", name: "Swap Exercise");

      if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
        return responseModel.data['data'] ?? "Exercise swapped successfully!";
      } else {
        return responseModel.data['message'] ?? responseModel.statusDescription;
      }
    } catch (e) {
      log("Error swapping exercise: $e");
      return "Failed to swap exercise: $e";
    }
  }

  Future<ExerciseRecordModel> getExerciseRecord(String exerciseId) async {
    try {
      final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey,
      );

      ResponseModel responseModel = await _client.customRequest(
        'GET',
        url: '${WebUrls.kGetExerciseRecordUrl}$exerciseId/record',
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
        final data = responseModel.data['data']['exerciseRecord'];
        ExerciseRecordModel exerciseRecord = ExerciseRecordModel.fromJson(data);
        log(exerciseRecord.toString(), name: "Exercise Record");
        return exerciseRecord;
      } else {
        throw Exception(
            responseModel.data['message'] ?? responseModel.statusDescription);
      }
    } catch (e) {
      log("Error fetching exercise record: $e");
      throw Exception("Failed to fetch exercise record: $e");
    }
  }

  Future<ExerciseModel> getSpecificExercise(String exerciseId) async {
    try {
      final token = await _sessionManagement.getSessionToken(
        tokenKey: SessionTokenKeys.kUserTokenKey,
      );

      ResponseModel responseModel = await _client.customRequest(
        'GET',
        url: '${WebUrls.kGetSpecificExerciseUrl}$exerciseId',
        requestHeader: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
        final data = responseModel.data['data']['exercise'];
        ExerciseModel exercise = ExerciseModel.fromJson(data);
        log(exercise.toString(), name: "Specific Exercise");
        return exercise;
      } else {
        throw Exception(
            responseModel.data['message'] ?? responseModel.statusDescription);
      }
    } catch (e) {
      log("Error fetching specific exercise: $e");
      throw Exception("Failed to fetch specific exercise: $e");
    }
  }

  Future<dynamic> addNoteForExercise({
  required String exerciseId,
  required String note,
}) async {
  try {
    final token = await _sessionManagement.getSessionToken(
      tokenKey: SessionTokenKeys.kUserTokenKey,
    );
    
  log(exerciseId);
    Map<String, dynamic> body = {
      'note': note,
    };

    ResponseModel responseModel = await _client.customRequest(
      'PUT',
      url: '${WebUrls.kAddNoteExerciseUrl}$exerciseId',
      requestBody: body,
      requestHeader: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    log("$responseModel", name: "Add Note For Exercise");

    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      return responseModel.data['data'] ?? "Note added successfully!";
    } else {
      return responseModel.data['message'] ?? responseModel.statusDescription;
    }
  } catch (e) {
    log("Error adding note: $e");
    return "Failed to add note: $e";
  }
}
}
