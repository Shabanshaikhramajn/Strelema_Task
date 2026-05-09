import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_task/models/user_model.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter_task/common_components/ommon_toast_msg.dart';
import 'package:flutter_task/service/api_service.dart';
import 'package:flutter_task/service/network/NetworkGuard.dart';
import 'package:flutter_task/service/api_endpoints.dart';

class AuthController extends GetxController {
  final ApiService _apiService = ApiService();
  final storage = GetStorage();
  TextEditingController phoneController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  var isLoading = false.obs;

  Future<void> login(String phone, String password) async {
    final hasInternet = await NetworkGuard.ensureInternet();
    if (!hasInternet) return;

    final phoneValue = phone.trim();
    final passwordValue = password.trim();

    if (phoneValue.isEmpty || passwordValue.isEmpty) {
      AppToast.info("Enter phone & password");
      return;
    }

    try {
      isLoading(true);

      final url = "${ApiEndpoints.users}?phone=$phoneValue";
      final response = await _apiService.get(url);

      log("User API Response: $response");

      if (response == null || response is! List) {
        AppToast.info("Something went wrong. Try again.");
        return;
      }

      final List<UserModel> users = response
          .map((e) => UserModel.fromJson(e))
          .toList();

      if (users.isEmpty) {
        AppToast.info("User not found. Please register.");
        return;
      }

      UserModel? matchedUser;

      for (var user in users) {
        if (user.password == passwordValue) {
          matchedUser = user;
          break;
        }
      }

      if (matchedUser == null) {
        AppToast.info("Wrong password. Please try again.");
        return;
      }

      storage.write("user", matchedUser.toJson());
      phoneController.clear();
      passwordController.clear();

      AppToast.success("Login successful");

      Future.delayed(const Duration(milliseconds: 500), () {
        Get.offAllNamed("/home");
      });
    } catch (e) {
      AppToast.info(e.toString());
    } finally {
      isLoading(false);
    }
  }
}
