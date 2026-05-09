import 'package:flutter/material.dart';
import 'package:flutter_task/common_components/AppValidators.dart';
import 'package:flutter_task/common_components/app_btn.dart';
import 'package:flutter_task/common_components/app_textfield.dart';
import 'package:flutter_task/presentation/login/login_controller.dart';
import 'package:flutter_task/routes/app_routes.dart';
import 'package:flutter_task/theme/app_colors.dart';
import 'package:flutter_task/theme/app_textstyle.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final AuthController controller = Get.put(AuthController());

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Form(
              key: formKey,
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Column(
                        children: [
                          Text(
                            "Welcome Back",
                            style: AppTextStyles.heading(context),
                          ),

                          const SizedBox(height: 8),
                        ],
                      ),
                    ),

                    const SizedBox(height: 40),
                    AppTextField(
                      controller: controller.phoneController,
                      label: "Phone Number",
                      keyboard: TextInputType.phone,
                      validator: AppValidators.validatePhone,
                    ),
                   const SizedBox(height: 10),
                   AppTextField(
                      controller: controller.passwordController,
                      label: "Password",
                      isPassword: true,
                      validator: AppValidators.validatePassword,
                    ),
                   const SizedBox(height: 25),
                   Obx(
                      () => AppButton(
                        text: "Login",
                        isLoading: controller.isLoading.value,
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            controller.login(
                              controller.phoneController.text,
                              controller.passwordController.text,
                            );
                          }
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account?",
                          style: AppTextStyles.small(context),
                        ),
                        TextButton(
                          onPressed: () {
                            Get.toNamed(AppRoutes.register);
                          },
                          child: const Text(
                            "Register",
                            style: TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
