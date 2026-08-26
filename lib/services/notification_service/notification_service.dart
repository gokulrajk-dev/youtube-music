import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../data/user_respository/user_respository.dart';

class FirebaseNotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final User_Respository user_respository = User_Respository();

  static const String _fcmDoneKey = 'fcm_token_posted';

  String? token;

  Future<void> initialize() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getBool(_fcmDoneKey) ?? false) {
        return;
      }

      NotificationSettings settings = await _messaging.requestPermission();

      final granted = settings.authorizationStatus == AuthorizationStatus.authorized ||
          settings.authorizationStatus == AuthorizationStatus.provisional;

      if (!granted) {
        return;
      }

      if (kIsWeb) {
        token = await _messaging.getToken(
          vapidKey: "BNO0blgChwDDpITEZFOksZ8uYP5-DBpKxY_nQobGHcwGzR8eP0bCXInsuYLGiMzsCtC-ARF1mfggBDQb4WaOHvU",
        );
      } else {
        token = await _messaging.getToken();
      }

      if (token != null) {
        final status = await user_respository.postFcmToken(token!);
        if (status == 200) {
          await prefs.setBool(_fcmDoneKey, true);
          Get.snackbar("Success", "Notifications enabled");

        }
      }
      print('fcm token $token');
    } catch (e) {
      print("the error in the init notification : ${e.toString()}");
    }
  }
}