
import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/app_config.dart';
import 'package:vikin_codes_machine_test_flutter/core/local_data_helper/local_data_helper.dart';

class ApiHelper {
  static final Dio dio = Dio();

  Future<dynamic> postData({
    required String endpoint,
    required Map<String, dynamic> body,
  }) async {
    log("POST BODY: $body");
    log("URL: $endpoint");

    try {
      final response = await dio.post(
        endpoint,
        data: body,
        options: Options(headers: getApiHeader()),
      );

      log("STATUS: ${response.statusCode}");
      log("RESPONSE: ${response.data}");

      return response.data;
    } on DioException catch (e) {
      log("POST ERROR: ${e.response?.statusCode}");
      log("POST ERROR DATA: ${e.response?.data}");
      rethrow;
    }
  }

  Future<dynamic> getData({required String endpoint}) async {
    log("GET URL: $endpoint");

    try {
      final response = await dio.get(
        endpoint,
        options: Options(headers: getApiHeader()),
      );

      log("STATUS CODE: ${response.statusCode}");
      log("RESPONSE DATA: ${response.data}");

      return response.data;
    } on DioException catch (e) {
      log("GET ERROR: ${e.response?.statusCode}");
      log("GET ERROR DATA: ${e.response?.data}");
      rethrow;
    }
  }

  String getToken() {
    return LocalDataHelper.getString(AppConfig.accessToken) ?? "";
  }

  Map<String, String> getApiHeader() {
    String access = getToken();

    log("TOKEN: $access");

    if (access.isNotEmpty) {
      return {
        "Accept": "*/*",
        "Content-Type": "application/json",
        "Authorization": "Bearer $access",
      };
    } else {
      return {
        "Accept": "*/*",
        "Content-Type": "application/json",
      };
    }
  }
}