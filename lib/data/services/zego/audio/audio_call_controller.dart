import 'package:astroyoni/controller/auth/signup_controller.dart';
import 'package:astroyoni/data/services/notification/notification_service.dart';
import 'package:astroyoni/data/services/permission/over_lay_dialog.dart';
import 'package:astroyoni/data/services/permission/permission_service.dart';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:system_alert_window/system_alert_window.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';
import 'package:zego_uikit_signaling_plugin/zego_uikit_signaling_plugin.dart';

enum CallType { audio, video }

AuthController auth = Get.put(AuthController());

class AudioCallController extends GetxController with WidgetsBindingObserver {
  bool _permissionsGranted = false;
  final Set<String> _handledCallIds = {};
  final inCall = false.obs;
  final callType = Rx<CallType?>(null);
  final channel = ''.obs;
  final isCaller = false.obs;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    switch (state) {
      case AppLifecycleState.resumed:
        initZego();
        break;
      case AppLifecycleState.inactive:
        break;
      case AppLifecycleState.paused:
        break;
      case AppLifecycleState.detached:
        break;
      case AppLifecycleState.hidden:
        break;
      // Alternatively, instead of last case, you could do:
      // default:
      //   print('Unknown app lifecycle state: $state');
    }
  }

  void initZego() async {
    bool ok = await PermissionService.checkAndRequestAllPermissions();
    while (!ok) {
      ok = await PermissionService.checkAndRequestAllPermissions();
      if (!ok) {
        await Future.delayed(const Duration(seconds: 2));
      }
    }

    final userID = auth.userModel.value?.clientCode ?? '';
    final userName = auth.userModel.value?.name ?? '';

    ZegoUIKitPrebuiltCallInvitationService().init(
      requireConfig: (ZegoCallInvitationData data) {
        final config = data.invitees.length > 1
            ? (data.type == ZegoCallType.videoCall
                ? ZegoUIKitPrebuiltCallConfig.groupVideoCall()
                : ZegoUIKitPrebuiltCallConfig.groupVoiceCall())
            : (data.type == ZegoCallType.videoCall
                ? ZegoUIKitPrebuiltCallConfig.oneOnOneVideoCall()
                : ZegoUIKitPrebuiltCallConfig.oneOnOneVoiceCall());

        config.avatarBuilder = (BuildContext context, Size size,
            ZegoUIKitUser? user, Map<String, dynamic> extraInfo) {
          const String? avatarUrl =
              "https://cdn-icons-png.flaticon.com/512/149/149071.png"; // Or from your backend

          if (avatarUrl != null && avatarUrl.isNotEmpty) {
            return ClipOval(
              child: Image.network(
                avatarUrl,
                fit: BoxFit.cover,
                width: size.width,
                height: size.height,
                errorBuilder: (_, __, ___) {
                  return _defaultAvatar(size, user);
                },
              ),
            );
          }

          // Default fallback
          return _defaultAvatar(size, user);
        };

        return config;
      },
      invitationEvents: ZegoUIKitPrebuiltCallInvitationEvents(
        onIncomingCallCanceled:
            (String callID, ZegoCallUser caller, String customData) {
          _handledCallIds.remove(callID);
          AwesomeNotifications().dismissAllNotifications();
        },
        onOutgoingCallDeclined:
            (String callID, ZegoCallUser caller, String customData) {
          AwesomeNotifications().dismissAllNotifications();
        },
        onOutgoingCallAccepted: (callID, ZegoCallUser user) {
          _handledCallIds.remove(callID);
          AwesomeNotifications().dismissAllNotifications();
        },
        onIncomingCallReceived: (
          String callID,
          ZegoCallUser caller,
          ZegoCallInvitationType callType,
          List<ZegoCallUser> callees,
          String customData,
        ) {
          if (_handledCallIds.contains(callID)) return;
          _handledCallIds.add(callID);

          NotificationService.createCallNotification(
            callerName: caller.name,
            callId: callID,
          );
        },
      ),
      appID: 326538069,
      appSign:
          '65a523e203b5545619c6665483becfd797ca4d3a03d1ddf792e67c09af7870de',
      userID: userID,
      userName: userName,
      token: "",
      plugins: [ZegoUIKitSignalingPlugin()],
    );
    final signalingPlugin = ZegoUIKitSignalingPlugin();
  }

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // Step 1: Request all permissions first
      _permissionsGranted =
          await PermissionService.checkAndRequestAllPermissions();

      if (!_permissionsGranted) {
        await OverlayPermissionDialog.show(Get.context!);

        while (!(_permissionsGranted =
            await SystemAlertWindow.checkPermissions() ?? false)) {
          await Future.delayed(const Duration(seconds: 1));
        }
      }

      // Step 2: Now init Zego AFTER permissions done
      // initZego();
    });
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    super.onClose();
  }

  void decline() {
    isCaller.value = false;
    channel.value = '';
    callType.value = null;
  }
}

Widget _defaultAvatar(Size size, ZegoUIKitUser? user) {
  return Container(
    width: size.width,
    height: size.height,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: Colors.grey.shade300,
    ),
    child: Center(
      child: Text(
        user?.name.isNotEmpty == true ? user!.name[0].toUpperCase() : "?",
        style: TextStyle(fontSize: size.width / 2, fontWeight: FontWeight.bold),
      ),
    ),
  );
}
