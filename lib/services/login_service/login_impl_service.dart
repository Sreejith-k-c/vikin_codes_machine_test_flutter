import 'package:vikin_codes_machine_test_flutter/common/constants/response_model.dart';

abstract class LoginService {
  Future<ResponseModel> postLogin(Map<String, dynamic> data);
}
