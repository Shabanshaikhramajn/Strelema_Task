import 'package:flutter_task/common_components/ommon_toast_msg.dart';
import 'package:flutter_task/service/api_service.dart';
import 'package:flutter_task/service/network/NetworkGuard.dart';
import 'package:get/get.dart';

import '../../models/QuestionnaireModel .dart';

class HomeController extends GetxController {
  final ApiService _apiService = ApiService();

  var isLoading = false.obs;
  var questionnaireList = <QuestionnaireModel>[].obs;

  final String apiUrl =
      "https://69edbcbc9163f839f8922e87.mockapi.io/questionnaires";

  @override
  void onInit() {
    fetchQuestionnaires();
    super.onInit();
  }

  // ================================
  // FETCH DATA
  // ================================
  Future<void> fetchQuestionnaires() async {
    if (!await NetworkGuard.ensureInternet()) return;

    try {
      isLoading(true);

      final response = await _apiService.get(apiUrl);

      if (response is List) {
        questionnaireList.value = response
            .map((e) => QuestionnaireModel.fromJson(e))
            .toList();
      }
    } catch (e) {
      AppToast.info(e.toString());
    } finally {
      isLoading(false);
    }
  }
}
