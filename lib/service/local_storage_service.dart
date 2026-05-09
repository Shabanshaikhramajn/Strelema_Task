import 'package:flutter_task/models/user_model.dart';
import 'package:get_storage/get_storage.dart';

class LocalStorageService {
  static final box = GetStorage();

  // ================= USER =================
  static void saveUser(UserModel user) {
    box.write("user_data", user.toJson());
  }

  static Map<String, dynamic>? getUser() {
    final data = box.read("user_data");
    if (data == null) return null;
    return Map<String, dynamic>.from(data);
  }

  static void logout() {
    box.remove("user_data");
    // ⚠️ DO NOT remove submissions (as per requirement)
  }

  // ================= SUBMISSIONS =================

  static void saveSubmission({
    required String questionnaireName,
    required double lat,
    required double long,
  }) {
    final List<dynamic> data = box.read("submissions") ?? [];

    final newItem = {
      "questionnaireName": questionnaireName,
      "latitude": lat,
      "longitude": long,
      "dateTime": DateTime.now().toIso8601String(),
    };

    data.add(newItem);

    box.write("submissions", data);
  }

  // ✅ SAFE READ (FIXED)
  static List<Map<String, dynamic>> getSubmissions() {
    final raw = box.read("submissions");

    if (raw == null || raw is! List) return [];

    return raw
        .whereType<Map>()
        .map((e) => Map<String, dynamic>.from(e))
        .toList();
  }

  // ================= COUNT =================
  static int getSubmissionCount() {
    return getSubmissions().length;
  }

  // ================= CLEAR (optional) =================
  static void clearSubmissions() {
    box.remove("submissions");
  }
}
