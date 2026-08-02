import 'package:firebase_messaging/firebase_messaging.dart';



class FirebaseNotificationService{
  final FirebaseMessaging _messaging =FirebaseMessaging.instance;

   Future<void> initialize()async{
    NotificationSettings settings =await _messaging.requestPermission();

    print("permission: ${settings.authorizationStatus}");

    String? token = await _messaging.getToken();

    print("fcm token : $token");
  }
}