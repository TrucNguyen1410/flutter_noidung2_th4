import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart'; // Để dùng debugPrint

class NotificationService {
  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  // Khởi tạo và xin quyền
  Future<void> initNotifications() async {
    try {
      print('--- [1] BẮT ĐẦU KHỞI TẠO THÔNG BÁO ---');

      // 1. Xin quyền thông báo
      NotificationSettings settings = await _firebaseMessaging.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );

      print('--- [2] TRẠNG THÁI QUYỀN: ${settings.authorizationStatus} ---');

      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        print('--- [3] ĐANG LẤY TOKEN (Vui lòng chờ)... ---');
        
        // 2. Lấy Token (Thường bị kẹt ở đây nếu mạng yếu)
        final fcmToken = await _firebaseMessaging.getToken();

        if (fcmToken != null) {
          print('============================================');
          print('FCM TOKEN (Copy cái này để test): $fcmToken');
          print('============================================');
        } else {
          print('!!! LỖI: Token trả về là NULL !!!');
        }
      } else {
        print('!!! LỖI: Người dùng từ chối cấp quyền thông báo !!!');
      }

      // 3. Lắng nghe thông báo khi App đang mở
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        print('--- NHẬN ĐƯỢC THÔNG BÁO MỚI ---');
        print('Tiêu đề: ${message.notification?.title}');
        print('Nội dung: ${message.notification?.body}');
      });

    } catch (e) {
      print('!!! LỖI NGHIÊM TRỌNG KHI LẤY TOKEN: $e !!!');
    }
  }
}