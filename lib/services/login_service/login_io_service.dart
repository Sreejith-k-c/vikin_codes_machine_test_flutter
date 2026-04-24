import 'package:vikin_codes_machine_test_flutter/common/constants/api_endpoints.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/response_model.dart';
import 'package:vikin_codes_machine_test_flutter/core/api_helper/api_helper.dart';
import 'package:vikin_codes_machine_test_flutter/services/login_service/login_impl_service.dart';

class LoginIoService extends LoginService {
  final ApiHelper _apiHelper = ApiHelper();

  @override
  Future<ResponseModel> postLogin(Map<String, dynamic> data) async {
    try {
      var encodedData = await _apiHelper.postData(
        endpoint: ApiEndpoint.endpointLogin,
        body: data,
      );

      final responseData = encodedData['data'];
      final successCode = encodedData['success'].toString();
      final isSuccess = successCode == "6000" || successCode == "200";

      return ResponseModel(
        data: responseData,
        status: successCode,
        value: isSuccess,
        token: isSuccess ? (responseData?['access'] ?? "") : "",
        error: encodedData['error'],
      );
    } catch (e) {
      rethrow;
    }
  }
}
