

import 'dart:developer';

import 'package:vikin_codes_machine_test_flutter/common/constants/api_endpoints.dart';
import 'package:vikin_codes_machine_test_flutter/core/api_helper/api_helper.dart';
import 'package:vikin_codes_machine_test_flutter/services/profile_service/profile_impl_service.dart';

class ProfileIoService extends ProfileService {
  final ApiHelper _apiHelper = ApiHelper();

  @override
  Future<dynamic> getUserdata() async {
    try {
      String endpoint = ApiEndpoint.endpointUserdata;

      var response = await _apiHelper.getData(endpoint: endpoint);

      log("SERVICE RESPONSE: $response");

      return response;
    } catch (e) {
      log("SERVICE ERROR: $e");
      rethrow;
    }
  }
}