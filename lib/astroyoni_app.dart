import 'package:astroyoni/controller/astrologers/astrologer_controller.dart';
import 'package:astroyoni/controller/auth/signup_controller.dart';
import 'package:astroyoni/data/services/zego/audio/audio_call_controller.dart';
import 'package:astroyoni/routes/routes.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:upgrader/upgrader.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';

class AstroyoniApp extends StatefulWidget {
  final GlobalKey<NavigatorState> navigatorKey;
  const AstroyoniApp({super.key, required this.navigatorKey});

  @override
  State<AstroyoniApp> createState() => _AstroyoniAppState();
}

class _AstroyoniAppState extends State<AstroyoniApp> {
  final AstrologerController controller = Get.put(AstrologerController());
  final AudioCallController audioCallController =
      Get.put(AudioCallController());
  final AuthController signupController = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return UpgradeAlert(
      showIgnore: true,
      showLater: true,
      showReleaseNotes: false,
      barrierDismissible: false,
      child: GetMaterialApp(
        debugShowCheckedModeBanner: false,
        navigatorKey: widget.navigatorKey,
        initialRoute: "/splash",
        getPages: appRoutes,
        theme: ThemeData(
          primaryColor: AppTheme.primaryColor,
          scaffoldBackgroundColor: Colors.white,
        ),
        builder: (BuildContext context, Widget? child) {
          return Stack(
            children: [
              child ?? const SizedBox(),
              ZegoUIKitPrebuiltCallMiniOverlayPage(
                contextQuery: () {
                  return widget.navigatorKey.currentState!.context;
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
