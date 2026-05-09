import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkChecker {
  static Future<bool> isConnected() async {
    try {
      final result = await Connectivity().checkConnectivity();

      // No network at all
      if (result == ConnectivityResult.none) {
        return false;
      }

      // Real internet test
      final lookup = await InternetAddress.lookup('google.com');

      if (lookup.isNotEmpty && lookup[0].rawAddress.isNotEmpty) {
        return true;
      }

      return false;
    } on SocketException {
      return false;
    } catch (_) {
      return false;
    }
  }
}
