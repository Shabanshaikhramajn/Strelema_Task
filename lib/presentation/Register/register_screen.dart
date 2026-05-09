import 'package:flutter/material.dart';
import 'package:flutter_task/common_components/AppValidators.dart';
import 'package:flutter_task/common_components/app_btn.dart';
import 'package:flutter_task/common_components/app_textfield.dart';
import 'package:flutter_task/common_components/custom_loader.dart';
import 'package:flutter_task/theme/app_colors.dart';
import 'package:flutter_task/theme/app_textstyle.dart';
import 'package:get/get.dart';
import 'register_controller.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final controller = RegisterController();

  @override
  void dispose() {
    controller.disposeControllers();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: AppColors.background,

          appBar: AppBar(
            title: Text("Create Account", style: AppTextStyles.title(context)),

            centerTitle: true,
            elevation: 0,
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.textPrimary,
          ),

          body: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(top: 50),
                  child: Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      // color: AppColors.background,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 15,
                          offset: Offset(0, 6),
                        ),
                      ],
                    ),

                    child: Form(
                      key: controller.formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text("Join Us", style: AppTextStyles.title(context)),

                          const SizedBox(height: 8),

                          Text(
                            "Create your account to continue",
                            style: AppTextStyles.subtitle(context),
                          ),

                          const SizedBox(height: 25),

                          AppTextField(
                            controller: controller.phoneController,
                            label: "Phone Number",
                            keyboard: TextInputType.phone,
                            validator: AppValidators.validatePhone,
                          ),

                          AppTextField(
                            controller: controller.passwordController,
                            label: "Password",
                            isPassword: true,
                            validator: AppValidators.validatePassword,
                          ),

                          AppTextField(
                            controller: controller.confirmPasswordController,
                            label: "Confirm Password",
                            isPassword: true,
                            validator: (value) =>
                                AppValidators.validateConfirmPassword(
                                  value,
                                  controller.passwordController.text,
                                ),
                          ),

                          const SizedBox(height: 20),

                          AppButton(
                            text: "Create Account",
                            isLoading: controller.isLoading,
                            onPressed: controller.register,
                          ),

                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                "Already have an account?",
                                style: TextStyle(color: Colors.grey),
                              ),
                              TextButton(
                                onPressed: () {
                                  Get.toNamed('/login');
                                },
                                child: const Text("Login"),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // if (controller.isLoading) const CustomLoader(),
            ],
          ),
        );
      },
    );
  }
}
