
import 'package:flutter/material.dart';
import 'package:flutter_task/theme/app_colors.dart';
import 'package:get/get.dart';

class AppToast {
  /// Success (Green)
  static void success(String message) {
    _showToast(
      message,
      background: AppColors.success,
      icon: Icons.check_circle,
    );
  }

  ///  Error (Red)
  static void error(String message) {
    _showToast(
      message,
      background: AppColors.error,
      icon: Icons.error,
    );
  }

  ///  Warning (Orange/Yellow)
  static void warning(String message) {
    _showToast(
      message,
      background: AppColors.warning,
      icon: Icons.warning_amber_rounded,
    );
  }

  /// ℹ Info (Blue)
  static void info(String message) {
    _showToast(
      message,
      background: Colors.blue,
      icon: Icons.info,
    );
  }

  static void _showToast(
    String message, {
    required Color background,
    required IconData icon,
  }) {
    Get.closeAllSnackbars();

    Get.snackbar(
      "",
      "",
      snackPosition: SnackPosition.TOP,
      backgroundColor: background,
      colorText: Colors.white,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      borderRadius: 12,
      duration: const Duration(seconds: 2),
      isDismissible: true,
      icon: Icon(icon, color: Colors.white),

      titleText: const SizedBox.shrink(),

      messageText: Text(
        message,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),

      forwardAnimationCurve: Curves.easeOut,
      animationDuration: const Duration(milliseconds: 250),
    );
  }
}