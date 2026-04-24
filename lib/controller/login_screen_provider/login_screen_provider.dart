import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/nav_key.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/response_model.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/route_names.dart';
import 'package:vikin_codes_machine_test_flutter/common/constants/app_config.dart';
import 'package:vikin_codes_machine_test_flutter/core/injection/injection_base.dart';
import 'package:vikin_codes_machine_test_flutter/core/local_data_helper/local_data_helper.dart';
import 'package:vikin_codes_machine_test_flutter/services/login_service/login_impl_service.dart';

class LoginScreenProvider extends ChangeNotifier {
  final loginService = locator<LoginService>();

  bool _isLoading = false;

  bool get isLoading => _isLoading;

  void onLogin(String uname, String password, bool ismobile) async {
    _isLoading = true;
    notifyListeners();

    var data = {"username": uname, "password": password, "is_mobile": ismobile};

    try {
      ResponseModel recData = await loginService.postLogin(data);

      log('Status: ${recData.status}');
      log('Value: ${recData.value}');
      log('Token: ${recData.token}');
      log('Error: ${recData.error}');

      final accessToken = recData.token;
      final userId = recData.data?['user_id'] ?? 0;

      if (recData.value && accessToken.isNotEmpty) {
        await LocalDataHelper.setString(AppConfig.accessToken, accessToken);
        await LocalDataHelper.setInt(AppConfig.userId, userId);

        log('Login Successful');
        log('Token stored: $accessToken');
        log('User ID stored: $userId');

        _isLoading = false;
        notifyListeners();

        navigatorKey.currentState?.pushNamedAndRemoveUntil(
          RouteNames.dashboardScreen,
          (route) => false,
        );
      } else {
        log('Login Failed: ${recData.error}');

        _isLoading = false;
        notifyListeners();

        ScaffoldMessenger.of(navigatorKey.currentContext!).showSnackBar(
          SnackBar(
            content: Text(recData.error ?? "Login Failed"),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      log('Login error: $e');

      _isLoading = false;
      notifyListeners();

      ScaffoldMessenger.of(navigatorKey.currentContext!).showSnackBar(
        const SnackBar(
          content: Text("Something went wrong"),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}
