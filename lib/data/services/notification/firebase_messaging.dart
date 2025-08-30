import 'package:astroyoni/controller/astrologers/astrologer_controller.dart';
import 'package:astroyoni/controller/booking/booking_controller.dart';
import 'package:astroyoni/data/common/insufficient_balance_alert.dart';
import 'package:astroyoni/data/common/logout_dialog.dart';
import 'package:astroyoni/data/common/session_complete_dialog.dart';
import 'package:astroyoni/data/services/notification/notification_service.dart';
import 'package:astroyoni/views/history/history_screen.dart';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

BookingController bookingController = Get.put(BookingController());
AstrologerController astrologerController = Get.put(AstrologerController());  
class FirebaseMessagingService {
  static final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  
  static Future<void> init() async {
    await _messaging.requestPermission();

    // Get the device token
    String? token = await _messaging.getToken();
    debugPrint("✅ FCM Token: $token");

    // Save token to backend here if needed

    // Handle notification if app was killed
    RemoteMessage? initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      _handleMessageNavigation(initialMessage);
    }

    // Handle notification when app is in background & tapped
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessageNavigation);

    // Handle notification when app is in foreground
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        if (message.notification != null) {
         auth.getProfile();
         astrologerController.getOngoingAstrologersCall();
         astrologerController.getOngoingAstrologersChat();
         astrologerController.getOngoingAstrologersVideo();
        
         if (message.notification?.title == 'Booking Marked as Complete') {
          
          // showBookingCompletedDialog(
          //   message: message.notification?.body ?? '',
          //   title: message.notification?.title ?? '',
          // );

          bookingController.getAllChatReq();
          bookingController.getAllCallReq();
          bookingController.getAllVideoCallReq();

        }

         if(message.notification!.title == 'Booking canceled for chat'){
           showCallDeclinedDialog(body: message.notification!.body!);
           bookingController.tabController.index = 0;
            bookingController.getAllChatReq();
            astrologerController.getAllChatReq();
         }

        if(message.notification!.title == 'Booking canceled for call'){
           showCallDeclinedDialog(body: message.notification!.body!);
           bookingController.tabController.index = 1;
           bookingController.getAllCallReq();
           astrologerController.getAllCallReq();
         }
         if(message.notification!.title == 'Booking canceled for video call'){
          showCallDeclinedDialog(body: message.notification!.body!);
          
          bookingController.tabController.index = 1;
            bookingController.getAllVideoCallReq();
            astrologerController.getAllVideoCallReq();
         }

        
          if(message.notification?.title == 'Astrologer Is Now Live for chat'){
            bookingController.tabController.index = 0;
            bookingController.getAllChatReq();
            astrologerController.getAllChatReq();
            astrologerController.getOngoingAstrologersChat();
            // Get.to(()=>const HistoryScreen());
          }

          if(message.notification?.title == 'Astrologer Is Now Live for calling'){
             bookingController.tabController.index = 1;
             bookingController.getAllCallReq();
             astrologerController.getAllCallReq();
             astrologerController.getOngoingAstrologersCall();
            //  Get.to(()=>const HistoryScreen());
          }
          
          if(message.notification?.title == 'Astrologer Is Now Live for video calling'){
             bookingController.tabController.index = 1;
             bookingController.getAllVideoCallReq();
             astrologerController.getAllVideoCallReq();
             astrologerController.getOngoingAstrologersVideo();
            //  Get.to(()=>const HistoryScreen());
          }

          NotificationService.createNotification(
            notificationLayout: NotificationLayout.Default,
            title: message.notification?.title,
            body: message.notification?.body,
            page: '/history',
          );
          

          // NotificationService.createCallingNotification(
          //   astrologerName: "Ajay",
          //   chatId: 2,
            
          // );
        }
      });
  }

  static void _handleMessageNavigation(RemoteMessage message) {
    final data = message.data;

    if (data.containsKey('chat_id')) {
      final chatId = data['chat_id'];
      // Get.to(() => ChatScreen(chatId: chatId));
    } else if (data.containsKey('call_id')) {
      final callId = data['call_id'];
      // Get.to(() => CallScreen(callId: callId));
    } else {
      debugPrint('⚠️ Unknown notification payload: $data');
    }
  }
}
