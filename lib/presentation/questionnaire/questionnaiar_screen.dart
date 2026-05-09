import 'package:flutter/material.dart';
import 'package:flutter_task/common_components/custom_loader.dart';
import 'package:flutter_task/presentation/questionnaire/questionnaire_controller.dart';
import 'package:flutter_task/theme/app_colors.dart';
import 'package:flutter_task/theme/app_textstyle.dart';
import 'package:get/get.dart';

class QuestionnaireScreen extends StatelessWidget {
  final QuestionnaireController controller = Get.put(QuestionnaireController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: Text("Questionnaire", style: AppTextStyles.title(context)),
        centerTitle: true,
        elevation: 0,
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.background,
      ),

      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CustomLoader());
        }

        if (controller.questionnaires.isEmpty) {
          return Center(
            child: Text(
              "No Questionnaire Found",
              style: AppTextStyles.subtitle(context),
            ),
          );
        }

        if (controller.selectedIndex.value >=
            controller.questionnaires.length) {
          return Center(
            child: Text(
              "Invalid Questionnaire",
              style: AppTextStyles.subtitle(context),
            ),
          );
        }

        final q = controller.questionnaires[controller.selectedIndex.value];

        return Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: q.questions.length,
                itemBuilder: (context, i) {
                  final question = q.questions[i];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),

                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),

                    child: Padding(
                      padding: const EdgeInsets.all(14),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Q${i + 1}. ${question.question}",
                            style: AppTextStyles.heading(context),
                          ),

                          const SizedBox(height: 12),

                          ...question.options.map((option) {
                            final isSelected =
                                question.selectedAnswer == option;

                            return Container(
                              margin: const EdgeInsets.only(bottom: 8),

                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.primaryLight
                                    : AppColors.surface,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isSelected
                                      ? AppColors.primary
                                      : Colors.grey.shade300,
                                ),
                              ),

                              child: RadioListTile<String>(
                                activeColor: AppColors.primary,
                                value: option,
                                groupValue: question.selectedAnswer,
                                onChanged: (val) {
                                  controller.selectAnswer(i, val!);
                                },
                                title: Text(
                                  option,
                                  style: AppTextStyles.body(context),
                                ),
                              ),
                            );
                          }).toList(),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: AppColors.surface,
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
              ),

              child: SizedBox(
                width: double.infinity,
                height: 50,

                child: Obx(
                  () => ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: controller.isSubmitting.value
                        ? null
                        : controller.submitResponse,
                    child: controller.isSubmitting.value
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Text("Submit", style: AppTextStyles.button),
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
