import 'package:flutter_task/presentation/Register/register_screen.dart';
import 'package:flutter_task/presentation/home/home_screen.dart';
import 'package:flutter_task/presentation/login/login_screen.dart';
import 'package:flutter_task/presentation/profile/profile_screen.dart';
import 'package:flutter_task/presentation/questionnaire/questionnaiar_screen.dart';
import 'package:get/get.dart';

import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(name: AppRoutes.login, page: () => LoginScreen()),
    GetPage(name: AppRoutes.register, page: () => RegisterScreen()),
    GetPage(
      name: AppRoutes.home,
      page: () => HomeScreen(),
    ),
    GetPage(
  name: AppRoutes.questionnaire,
  page: () => QuestionnaireScreen(),
),
    GetPage(
      name: AppRoutes.profile,
      page: () => ProfileScreen(),
    ),
  ];
}
