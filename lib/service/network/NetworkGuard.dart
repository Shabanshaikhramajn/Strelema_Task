
import 'package:flutter_task/common_components/ommon_toast_msg.dart';
import 'package:flutter_task/service/network/network_checker.dart';

class NetworkGuard {
  static Future<bool> ensureInternet() async {
    final connected = await NetworkChecker.isConnected();

    if (!connected) {
      AppToast.info("No Internet Please check your internet connection");
      return false;
    }

    return true;
  }
}
