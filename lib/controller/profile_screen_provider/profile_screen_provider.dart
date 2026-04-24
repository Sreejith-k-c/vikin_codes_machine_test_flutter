

import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:vikin_codes_machine_test_flutter/core/injection/injection_base.dart';
import 'package:vikin_codes_machine_test_flutter/models/profile_screen_model/profile_screen_model.dart';
import 'package:vikin_codes_machine_test_flutter/services/profile_service/profile_impl_service.dart';

class ProfileScreenProvider with ChangeNotifier {
  final profileService = locator<ProfileService>();

  ProfileModel profileModel = ProfileModel();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> fetchUserdata() async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      final recData = await profileService.getUserdata();

      log("API FINAL DATA: $recData");

      if (recData != null && recData["StatusCode"] == 6000) {
        profileModel = ProfileModel.fromJson(recData);
      } else {
        _errorMessage =
            recData?["message"] ?? "Failed to load profile data";
      }
    } catch (e) {
      log("Provider Error: $e");
      _errorMessage = "Something went wrong";
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}