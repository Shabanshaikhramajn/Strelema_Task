import 'package:flutter/material.dart';
import 'package:flutter_task/common_components/ommon_toast_msg.dart';
import 'package:flutter_task/service/api_service.dart';
import 'package:flutter_task/service/network/NetworkGuard.dart';
import 'package:get/get.dart';

class RegisterController extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  final formKey = GlobalKey<FormState>();

  final phoneController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool isLoading = false;

  final String url = "https://69eb77f097482ad5c527bf56.mockapi.io/users";

  void setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  Future<void> register() async {
    if (!formKey.currentState!.validate()) return;

    final hasInternet = await NetworkGuard.ensureInternet();
    if (!hasInternet) return;

    try {
      setLoading(true);

      final body = {
        "phone": phoneController.text.trim(),
        "password": passwordController.text.trim(),
        "confirm password": confirmPasswordController.text.trim(),
      };

      final response = await _apiService.post(url, body);

      AppToast.success("User registered successfully");

      debugPrint("REGISTER RESPONSE: $response");

      await Future.delayed(const Duration(milliseconds: 500));

      clearControllers();

      Get.offAllNamed('/login');
    } catch (e) {
      AppToast.error(e.toString());
    } finally {
      setLoading(false);
    }
  }

  void clearControllers() {
    phoneController.clear();
    passwordController.clear();
    confirmPasswordController.clear();
  }

  void disposeControllers() {
    phoneController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
  }
}
