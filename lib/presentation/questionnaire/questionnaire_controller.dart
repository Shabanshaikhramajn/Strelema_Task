import 'dart:developer';

import 'package:flutter_task/routes/app_routes.dart';
import 'package:flutter_task/service/api_service.dart';
import 'package:flutter_task/service/local_storage_service.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';

import '../../common_components/ommon_toast_msg.dart';
import '../../models/QuestionnaireModel .dart';

class QuestionnaireController extends GetxController {
  final ApiService api = ApiService();

  var questionnaires = <QuestionnaireModel>[].obs;
  var isLoading = false.obs;
  var isSubmitting = false.obs;

  var selectedIndex = 0.obs;

  // ========================= FETCH =========================
  Future<void> fetchQuestionnaires() async {
    try {
      isLoading.value = true;

      final res = await api.get(
        "https://69edbcbc9163f839f8922e87.mockapi.io/questionnaires",
      );

      questionnaires.value = (res as List)
          .map((e) => QuestionnaireModel.fromJson(e))
          .toList();
    } catch (e) {
      AppToast.error(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ===================== SELECT ANSWER =====================
  void selectAnswer(int qIndex, String answer) {
    final current = questionnaires[selectedIndex.value];

    final updated = List<QuestionModel>.from(current.questions);

    updated[qIndex] = QuestionModel(
      question: updated[qIndex].question,
      options: updated[qIndex].options,
      selectedAnswer: answer,
    );

    questionnaires[selectedIndex.value] = QuestionnaireModel(
      id: current.id,
      title: current.title,
      description: current.description,
      questions: updated,
    );

    questionnaires.refresh();
  }

  // ===================== VALIDATION =====================
  bool validate() {
    if (questionnaires.isEmpty) return false;

    return questionnaires[selectedIndex.value].questions.every(
      (e) => e.selectedAnswer.isNotEmpty,
    );
  }

  // ===================== SUBMIT =====================
 
  Future<void> submitResponse() async {
  if (isSubmitting.value) return;

  isSubmitting.value = true;

  try {
    if (questionnaires.isEmpty) {
      AppToast.error("No data found");
      return;
    }

    final q = questionnaires[selectedIndex.value];

    if (!validate()) {
      AppToast.warning("Please answer all questions");
      return;
    }

    final pos = await getCurrentLocation();

    if (pos == null) {
      AppToast.error("Location not available");
      return;
    }

    final now = DateTime.now().toIso8601String();

    final body = {
      "questionnaireId": q.id,
      "answers": q.questions.map((e) => {
            "question": e.question,
            "selected": e.selectedAnswer,
          }).toList(),
      "latitude": pos.latitude,
      "longitude": pos.longitude,
      "submittedAt": now,
    };

     LocalStorageService.saveSubmission(
      questionnaireName: q.title,
      lat: pos.latitude,
      long: pos.longitude,
    );

    AppToast.success("Submitted Successfully");
    Get.offAllNamed(AppRoutes.home);
    Future(() async {
      try {
        await api.post(
          "https://69edbcbc9163f839f8922e87.mockapi.io/submissions",
          body,
        );

        log("Background API success");
      } catch (e) {
        log("Background API failed: $e");
      }
    });

  } catch (e) {
    AppToast.error(e.toString());
  } finally {
    isSubmitting.value = false;
  }
}

  // ===================== LOCATION =====================
  Future<Position?> getCurrentLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        await Geolocator.openLocationSettings();
        return null;
      }

      LocationPermission permission = await Geolocator.checkPermission();

      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }

      if (permission == LocationPermission.deniedForever ||
          permission == LocationPermission.denied) {
        await Geolocator.openAppSettings();
        return null;
      }

     
      try {
        return await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.low,
          timeLimit: const Duration(seconds: 5),
        );
      } catch (_) {
       
        return await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.medium,
          timeLimit: const Duration(seconds: 10),
        );
      }
    } catch (e) {
      log("LOCATION ERROR: $e");
      return null;
    }
  }
}
