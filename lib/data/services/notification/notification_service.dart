import 'dart:async';
import 'package:astroyoni/data/services/navigation/global_navigator.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zego_uikit_prebuilt_call/zego_uikit_prebuilt_call.dart';

class NotificationService {
  static const String _notificationPermissionRequestedKey =
      'notification_permission_requested';

  static Future<void> initializeNotification() async {
    AwesomeNotifications().initialize(
      null,
      [
        NotificationChannel(
          importance: NotificationImportance.High,
          channelShowBadge: true,
          channelGroupKey: 'basic_channel_group',
          channelKey: 'basic_channel',
          channelName: 'Basic notifications',
          channelDescription: 'Notification channel for basic tests',
          defaultColor: AppTheme.primaryColor,
          ledColor: Colors.white,
        ),
        NotificationChannel(
          importance: NotificationImportance.High,
          channelShowBadge: true,
          channelGroupKey: 'call_channel_group',
          channelKey: 'call_channel',
          channelName: 'Call notifications',
          channelDescription: 'Notification channel for incoming calls',
          defaultColor: AppTheme.primaryColor,
          ledColor: Colors.white,
          enableVibration: true,
          playSound: true,
        ),
      ],
      channelGroups: [
        NotificationChannelGroup(
          channelGroupKey: 'basic_channel_group',
          channelGroupName: 'Basic group',
        ),
        NotificationChannelGroup(
          channelGroupKey: 'call_channel_group',
          channelGroupName: 'Call group',
        ),
      ],
      debug: true,
    );

    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool? isPermissionRequested =
        prefs.getBool(_notificationPermissionRequestedKey);

    if (isPermissionRequested == null || !isPermissionRequested) {
      bool isAllowed = await AwesomeNotifications().isNotificationAllowed();

      if (!isAllowed) {
        await AwesomeNotifications().requestPermissionToSendNotifications();
      }

      await prefs.setBool(_notificationPermissionRequestedKey, true);
    }

    await AwesomeNotifications().setListeners(
      onActionReceivedMethod: onActionReceivedMethod,
      onDismissActionReceivedMethod: onDismissActionReceivedMethod,
      onNotificationCreatedMethod: onNotificationCreatedMethod,
      onNotificationDisplayedMethod: onNotificationDisplayedMethod,
    );
  }

  static Future<void> createNotification({
    String? title,
    String? body,
    String? page,
    String? picture,
    required NotificationLayout notificationLayout,
  }) async {
    if (picture != null) {
      await AwesomeNotifications().createNotification(
        content: NotificationContent(
          id: -10,
          channelKey: 'basic_channel',
          title: title,
          body: body,
          bigPicture: picture,
          notificationLayout: notificationLayout,
          payload: {'page': page},
        ),
      );
    } else {
      await AwesomeNotifications().createNotification(
        content: NotificationContent(
          id: -10,
          channelKey: 'basic_channel',
          title: title,
          body: body,
          notificationLayout: notificationLayout,
          payload: {'page': page},
        ),
      );
    }
  }

  /// Create call notification with Accept and Reject buttons.
  /// Auto closes after 50 seconds.
  static Future<void> createCallNotification({
    required String callerName,
    String? callId,
  }) async {
    // Generate a unique ID for this notification.
    final int notificationId = DateTime.now().millisecondsSinceEpoch ~/ 1000;

    await AwesomeNotifications().createNotification(  
      content: NotificationContent(
         notificationLayout: NotificationLayout.Default,
        autoDismissible: false,
        wakeUpScreen: true,     // Screen ko wake kare jab notification aaye
        fullScreenIntent: true, // Full screen intent, jaise incoming call screen
        // customSound: 'resource://raw/call', // Custom ringtone, android me res/raw folder me
        timeoutAfter: const Duration(seconds: 30),    // 60 seconds me apne aap dismiss ho jaye (optional)
        locked: true,           // Notification locked rahe
        displayOnForeground: true,
        displayOnBackground: true,
        id: notificationId,
        channelKey: 'call_channel',
        title: 'Incoming call',
        body: 'Call from $callerName',
        // To keep notification until user responds or timeout.
      ),
      actionButtons: [
        NotificationActionButton(
          key: 'ACCEPT_CALL',
          label: 'Accept',
          color: Colors.green,
          autoDismissible: true,
        ),
        NotificationActionButton(
          key: 'REJECT_CALL',
          label: 'Reject',
          color: Colors.red,
          autoDismissible: true,
        ),
      ],
    );

    // Auto dismiss notification after 50 seconds
    Timer(const Duration(seconds: 50), () async {
      await AwesomeNotifications().dismiss(notificationId);
    });
  }

  @pragma("vm:entry-point")
  static Future<void> onActionReceivedMethod(
      ReceivedAction receivedAction) async {
    final String? actionKey = receivedAction.buttonKeyPressed;

    if (actionKey == 'ACCEPT_CALL') {
      ZegoUIKitPrebuiltCallInvitationService().accept(customData: "");
      await AwesomeNotifications().dismiss(receivedAction.id ?? 0);
    } else if (actionKey == 'REJECT_CALL') {
      ZegoUIKitPrebuiltCallInvitationService().reject(customData: "");
      await AwesomeNotifications().dismiss(receivedAction.id ?? 0);
    } else {
      // Handle navigation for normal notifications
      final page = receivedAction.payload?['page'];

      if (page != null) {
        if (Get.context != null) {
          Get.toNamed(page);
        } else {
          GlobalNavigator.navigatorKey.currentState?.pushNamed(page);
        }
      }
    }
  }

  @pragma("vm:entry-point")
  static Future<void> onDismissActionReceivedMethod(
      ReceivedAction receivedAction) async {}

  @pragma("vm:entry-point")
  static Future<void> onNotificationCreatedMethod(
      ReceivedNotification receivedNotification) async {}

  @pragma("vm:entry-point")
  static Future<void> onNotificationDisplayedMethod(
      ReceivedNotification receivedNotification) async {}
}
