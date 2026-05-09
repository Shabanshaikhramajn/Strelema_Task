// import 'package:flutter/material.dart';
// import 'package:flutter_task/presentation/questionnaire/questionnaiar_screen.dart';
// import 'package:flutter_task/presentation/questionnaire/questionnaire_controller.dart';
// import 'package:get/get.dart';

// class HomeScreen extends StatefulWidget {
//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   final controller = Get.put(QuestionnaireController());

//   @override
//   void initState() {
//     super.initState();
//     controller.fetchQuestionnaires();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Questionnaires")),
//       body: Obx(() {
//         if (controller.isLoading.value) {
//           return Center(child: CircularProgressIndicator());
//         }

//         if (controller.questionnaires.isEmpty) {
//           return Center(child: Text("No Questionnaires Found"));
//         }

//         return ListView.builder(
//           itemCount: controller.questionnaires.length,
//           itemBuilder: (context, index) {
//             final item = controller.questionnaires[index];

//             return Card(
//               margin: EdgeInsets.all(10),
//               child: ListTile(
//                 title: Text(item.title),
//                 subtitle: Text(item.description),
//                 onTap: () {
//                   controller.selectedIndex.value = index;
//                   Get.to(() => QuestionnaireScreen());
//                 },
//               ),
//             );
//           },
//         );
//       }),
//     );
//   }
// }

//======================================

import 'package:flutter/material.dart';
import 'package:flutter_task/common_components/custom_loader.dart';
import 'package:flutter_task/presentation/questionnaire/questionnaiar_screen.dart';
import 'package:flutter_task/presentation/questionnaire/questionnaire_controller.dart';
import 'package:flutter_task/routes/app_routes.dart';
import 'package:flutter_task/theme/app_colors.dart';
import 'package:flutter_task/theme/app_textstyle.dart';
import 'package:get/get.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final controller = Get.put(QuestionnaireController());

  @override
  void initState() {
    super.initState();
    controller.fetchQuestionnaires();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        title: Text("Questionnaires", style: AppTextStyles.title(context)),
        centerTitle: true,
        backgroundColor: AppColors.primary,
        elevation: 0,

        actions: [
          IconButton(
            icon: const Icon(Icons.person, color: AppColors.primaryLight),
            onPressed: () {
              Get.toNamed(AppRoutes.profile);
            },
          ),
        ],
      ),
      body: Obx(() {
        /// LOADING
        if (controller.isLoading.value) {
          return const Center(child: CustomLoader());
        }

        /// EMPTY
        if (controller.questionnaires.isEmpty) {
          return Center(
            child: Text(
              "No Questionnaires Found",
              style: AppTextStyles.subtitle(context),
            ),
          );
        }

        /// LIST
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.questionnaires.length,
          itemBuilder: (context, index) {
            final item = controller.questionnaires[index];

            return GestureDetector(
              onTap: () {
                controller.selectedIndex.value = index;
                Get.to(() => QuestionnaireScreen());
              },

              child: Container(
                margin: const EdgeInsets.only(bottom: 12),

                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.textPrimary,

                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),

                child: Padding(
                  padding: const EdgeInsets.all(14),

                  child: Row(
                    children: [
                      /// ICON
                      Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.assignment,
                          color: AppColors.primary,
                        ),
                      ),

                      const SizedBox(width: 12),

                      /// TEXT
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              style: AppTextStyles.heading(context),
                            ),

                            const SizedBox(height: 4),

                            Text(
                              item.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.small(context),
                            ),
                          ],
                        ),
                      ),

                      const Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: AppColors.textSecondary,
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
