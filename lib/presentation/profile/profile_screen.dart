import 'package:flutter/material.dart';
import 'package:flutter_task/common_components/app_btn.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'profile_controller.dart';

class ProfileScreen extends StatelessWidget {
  final controller = Get.put(ProfileController());

  ProfileScreen({super.key});

  void logout() {
    final box = GetStorage();

    box.remove("user");
    box.remove("submissions");

    Get.offAllNamed("/login");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),

      body: Obx(() {
        final user = controller.user;
        final submissions = controller.submissions;

        final name = user["name"] ?? "No Name";
        final phone = user["phone"] ?? "No Phone";
        final avatar = user["avatar"] ?? "";

        return SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 20),

              /// ================= USER CARD =================
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 10),
                  ],
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundImage: avatar.isNotEmpty
                          ? NetworkImage(avatar)
                          : null,
                      child: avatar.isEmpty ? const Icon(Icons.person) : null,
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            phone,
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// ================= TOTAL SUBMISSIONS =================
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.indigo,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Total Submitted",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                    Text(
                      "${submissions.length}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// ================= HISTORY =================
              submissions.isEmpty
                  ? const Padding(
                      padding: EdgeInsets.all(20),
                      child: Text("No submission history found"),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: submissions.length,
                      itemBuilder: (_, i) {
                        final item = submissions[i];

                        return Container(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 6,
                          ),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: const [
                              BoxShadow(color: Colors.black12, blurRadius: 6),
                            ],
                          ),
                          child: ListTile(
                            leading: const Icon(
                              Icons.assignment,
                              color: Colors.indigo,
                            ),
                            title: Text(
                              item["questionnaireName"] ?? "",
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: Text(
                              item["dateTime"] ?? "",
                              style: TextStyle(color: Colors.grey.shade600),
                            ),
                          ),
                        );
                      },
                    ),

              const SizedBox(height: 20),

              /// ================= LOGOUT BUTTON =================
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: AppButton(
                  text: "Logout",
                  icon: Icons.logout,
                  color: Colors.red,
                  onPressed: () {
                    Get.defaultDialog(
                      title: "Logout",
                      middleText: "Are you sure you want to logout?",
                      textCancel: "Cancel",
                      textConfirm: "Logout",
                      confirmTextColor: Colors.white,
                      onConfirm: () {
                        final box = GetStorage();
                        box.remove("user");
                        box.remove("submissions");

                        Get.offAllNamed("/login");
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      }),
    );
  }
}
