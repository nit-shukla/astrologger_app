import 'package:astroyoni/astroyoni_app.dart';
import 'package:astroyoni/controller/auth/signup_controller.dart';
import 'package:astroyoni/data/services/navigation/global_navigator.dart';
import 'package:astroyoni/data/services/notification/firebase_messaging.dart';
import 'package:astroyoni/data/services/notification/notification_service.dart';
import 'package:astroyoni/data/services/socket/socket_service.dart';
import 'package:astroyoni/data/services/zego/audio/audio_call_controller.dart';
import 'package:astroyoni/firebase_options.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';


AuthController authController = Get.put(AuthController());
AudioCallController callController = Get.put(AudioCallController());
void main() async {
  
  WidgetsFlutterBinding.ensureInitialized();
  
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    await FirebaseMessagingService.init(); 
    NotificationService.initializeNotification();
    if (await authController.isLoggedIn()) {
      await EchoService.initialize();
      //  callController.initZego();
      ZegoUIKitPrebuiltCallInvitationService().setNavigatorKey(GlobalNavigator.navigatorKey);

      ZegoUIKit().initLog().then((value) {
        ZegoUIKitPrebuiltCallInvitationService().useSystemCallingUI(
          [ZegoUIKitSignalingPlugin()],
        );
      });
  }
  runApp(AstroyoniApp(navigatorKey: GlobalNavigator.navigatorKey));
}
