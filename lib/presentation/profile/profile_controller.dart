import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ProfileController extends GetxController {
  final box = GetStorage();

  var user = {}.obs;
  var submissions = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    loadData();
    super.onInit();
  }

  void loadData() {
    user.value = box.read("user") ?? {};
    submissions.value =
        List<Map<String, dynamic>>.from(box.read("submissions") ?? []);
  }
}