import 'dart:io';
import 'package:astroyoni/data/services/permission/over_lay_dialog.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:system_alert_window/system_alert_window.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';

class PermissionService {
  static const String overlayKey = 'overlay_permission_granted';
  static const String micKey = 'mic_permission_granted';
  static const String cameraKey = 'camera_permission_granted';

  /// Checks and requests Camera, Microphone, and Overlay permissions.
  /// Shows custom dialog for overlay if not granted.
  static Future<bool> checkAndRequestAllPermissions() async {
    final prefs = await SharedPreferences.getInstance();

    // --- CAMERA ---
    var cameraStatus = await Permission.camera.status;
    if (!cameraStatus.isGranted) {
      cameraStatus = await Permission.camera.request();
    }
    prefs.setBool(cameraKey, cameraStatus.isGranted);

    // --- MICROPHONE ---
    var micStatus = await Permission.microphone.status;
    if (!micStatus.isGranted) {
      micStatus = await Permission.microphone.request();
    }
    prefs.setBool(micKey, micStatus.isGranted);

    // --- OVERLAY (Android only) ---
   
    bool overlayGranted = true;
   
    if (Platform.isAndroid) {
      overlayGranted = await SystemAlertWindow.checkPermissions() ?? false;

      if (!overlayGranted) {
        final ctx = Get.overlayContext ?? Get.context;
        if (ctx != null) {
          await OverlayPermissionDialog.show(ctx);
        }
        // After dialog auto-closes, check again
        overlayGranted = await SystemAlertWindow.checkPermissions() ?? false;
      }

      prefs.setBool(overlayKey, overlayGranted);
    }

    return (await Permission.camera.status).isGranted &&
    (await Permission.microphone.status).isGranted &&
     (Platform.isIOS || overlayGranted);
  }

  /// Fallback method to open Android overlay settings
  static Future<void> openOverlaySettings() async {
    if (!Platform.isAndroid) return;

    const platform = MethodChannel('overlay_settings');
    try {
      await platform.invokeMethod('openOverlaySettings');
    } on PlatformException catch (e) {
      print("Failed to open overlay settings: $e");
    }
  }
}
