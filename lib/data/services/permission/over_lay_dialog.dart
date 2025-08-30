import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:system_alert_window/system_alert_window.dart';

class OverlayPermissionDialog {
  static Future<void> show(BuildContext context) async {
    if (!Platform.isAndroid) return;

    Timer? timer;

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) {
        // Background check every 1 second
        timer = Timer.periodic(const Duration(seconds: 1), (t) async {
          final granted = await SystemAlertWindow.checkPermissions() ?? false;
          if (granted && Navigator.of(ctx).canPop()) {
            t.cancel();
            Navigator.of(ctx).pop();
          }
        });

        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.layers, color: Colors.blueAccent, size: 60),
                const SizedBox(height: 16),
                const Text(
                  "Display Over Apps Permission",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                Text(
                  "This app requires permission to display over other apps. "
                  "Please tap Allow to open settings and enable it.",
                  style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),

                // Allow Button
                ElevatedButton(
                  onPressed: () async {
                    await SystemAlertWindow.requestPermissions();
                    final granted =
                        await SystemAlertWindow.checkPermissions() ?? false;
                    if (!granted) {
                      await _openOverlaySettings();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 32, vertical: 12),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text(
                    "Allow",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),

                const SizedBox(height: 12),

                // Close Button
                TextButton(
                  onPressed: () {
                    timer?.cancel();
                    Navigator.of(ctx).pop();
                  },
                  child: const Text(
                    "Close",
                    style: TextStyle(color: Colors.red, fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ).whenComplete(() {
      timer?.cancel();
    });
  }

  static Future<void> _openOverlaySettings() async {
    const platform = MethodChannel('overlay_settings');
    try {
      await platform.invokeMethod('openOverlaySettings');
    } on PlatformException catch (e) {
      debugPrint("Failed to open overlay settings: $e");
    }
  }
}
