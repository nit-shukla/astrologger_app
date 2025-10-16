import 'dart:io';
import 'package:astroyoni/controller/auth/signup_controller.dart';
import 'package:astroyoni/data/common/app_bar/additional_app_bar.dart';
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/data/common/loading/custom_loading.dart';
import 'package:astroyoni/data/common/logout_dialog.dart';
import 'package:astroyoni/views/settings/privacy_policy_screen.dart';
import 'package:astroyoni/views/settings/support_screen.dart';
import 'package:astroyoni/views/settings/terms_screen.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:system_alert_window/system_alert_window.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsScreen extends StatelessWidget {
  SettingsScreen({super.key});
  final AuthController controller = Get.put(AuthController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AdditionalAppBar(
        title: 'Settings',
      ),
      body: Obx(
        () => ListView(
          padding: const EdgeInsets.all(10),
          children: [
            Center(
              child: Column(
                children: [
                  const NotificationToggle(),
                  const OverlayPermissionToggle(), // 👈 Added new toggle
                  ListTile(
                    onTap: () {
                      Get.to(() => const SupportScreen());
                    },
                    title: const CustomText(textKey: "Support",fontSize: 15,),
                  ),
                  ListTile(
                      onTap: () async {
                        final Uri url = Uri.parse(
                            "https://play.google.com/store/apps/details?id=com.astroyoni.userapp");
                        if (!await launchUrl(url,
                            mode: LaunchMode.externalApplication)) {
                          throw Exception('Could not launch $url');
                        }
                      },
                      title: const CustomText(textKey: "Give us feedback",fontSize: 15,)),
                  ListTile(
                      onTap: () {
                        Get.to(() => const TermsAndConditionsScreen(
                          url: "https://www.astroyoni.com/privacy-policy",
                          title: "Terms and Conditions",


                        ));
                      },

                      title: const CustomText(
                        textKey: "Terms and Conditions",fontSize: 15,
                      )),
                  ListTile(
                      onTap: () {
                        Get.to(() => const PrivacyPolicyScreen());
                      },
                      title: const CustomText(textKey: "Privacy Policy",fontSize: 15,)),
                  if (controller.isLogin.value)
                    ListTile(
                        onTap: () {
                          showCustomLogoutDialog();
                        },
                        title: const CustomText(
                          textKey: "Logout",
                          color: AppTheme.primaryColor,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        )),
                  if (controller.isLogin.value)
                    ListTile(
                        onTap: () {
                          showCustomDeleteDialog();
                        },
                        title: const CustomText(
                          textKey: "Delete Account",
                          color: Colors.red,
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        )),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class NotificationToggle extends StatefulWidget {
  const NotificationToggle({Key? key}) : super(key: key);

  @override
  State<NotificationToggle> createState() => _NotificationToggleState();
}

class _NotificationToggleState extends State<NotificationToggle> {
  bool _isNotificationOn = true;

  Future<void> _toggleNotification(bool value) async {
    setState(() {
      _isNotificationOn = value;
    });

    if (!_isNotificationOn) {
      // Redirect to device notification settings
      await openAppSettings();
    }
  }

  @override
  Widget build(BuildContext context) {
    return _buildRow(
      "Notification",
      _isNotificationOn,
      _toggleNotification,
    );
  }

  Widget _buildRow(String title, bool value, Function(bool) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(left: 15.0, right: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomText(textKey: title,fontSize: 15,),
          Transform.scale(
            scale: 0.8,
            child: Switch(
              activeColor: Colors.green,
              value: value,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}

class OverlayPermissionToggle extends StatefulWidget {
  const OverlayPermissionToggle({Key? key}) : super(key: key);

  @override
  State<OverlayPermissionToggle> createState() =>
      _OverlayPermissionToggleState();
}

class _OverlayPermissionToggleState extends State<OverlayPermissionToggle> {
  bool _isOverlayGranted = false;

  @override
  void initState() {
    super.initState();
    _checkOverlayPermission();
  }

  Future<void> _checkOverlayPermission() async {
    if (Platform.isAndroid) {
      var status = await Permission.systemAlertWindow.status;
      setState(() {
        _isOverlayGranted = status.isGranted;
      });
    }
  }

  Future<void> _openOverlaySettings() async {
    if (Platform.isAndroid) {
      await openAppSettings(); 
      await Future.delayed(const Duration(seconds: 1));
      _checkOverlayPermission();
    }
  }

  Future<void> _toggleOverlay() async {
    await _openOverlaySettings();
  }

  void _showHintDialog() {
  showDialog(
    context: context,
    barrierDismissible: true,
    builder: (context) {
      return Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(20),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black12.withOpacity(0.1),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icon top
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.info_outline,
                  color: AppTheme.primaryColor,
                  size: 40,
                ),
              ),

              const SizedBox(height: 15),

              // Title
              const Text(
                "Enable Overlay Permission",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 12),

              // Steps
              const Text(
                "Follow these steps:\n\n"
                "1️. Go to *Settings*.\n"
                "2️. Tap on *Apps* or *Apps & Notifications*.\n"
                "3️. Find and select *Astroyoni* app.\n"
                "4️. Tap on *Display over other apps*.\n"
                "5️. Enable the permission toggle.",
                style: TextStyle(
                  fontSize: 15,
                  height: 1.5,
                  color: Colors.black54,
                ),
              ),

              const SizedBox(height: 20),

              // Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.grey[600],
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Close"),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 12),
                    ),
                    onPressed: () async {
                      Navigator.pop(context);
                      await openAppSettings();
                    },
                    child: const Text(
                      "Open Settings",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      );
    },
  );
}


  @override
  Widget build(BuildContext context) {
    return _buildRowForOverlay(
      "Check Video & Audio Calls Permission",
      _isOverlayGranted,
      _toggleOverlay,
    );
  }

  Widget _buildRow(String title, bool value, Function(bool) onChanged) {
    return Padding(
      padding: const EdgeInsets.only(left: 15.0, right: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CustomText(textKey: title),
              IconButton(
                icon: const Icon(Icons.info_outline, size: 18, color: Colors.grey),
                onPressed: _showHintDialog, // 👈 show steps
              ),
            ],
          ),
          Transform.scale(
            scale: 0.8,
            child: Switch(
              activeColor: Colors.green,
              value: value,
              onChanged: (val) => onChanged(val),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRowForOverlay(String title, bool value, Function() onTap) {
    return Padding(
      padding: const EdgeInsets.only(left: 15.0, right: 10),
      child: InkWell(
        onTap: onTap  ,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                CustomText(textKey: title,fontSize: 15,),
                IconButton(
                  icon: const Icon(Icons.info_outline, size: 18, color: Colors.grey),
                  onPressed: _showHintDialog, // 👈 show steps
                ),
              ],
            ),
            
          ],
        ),
      ),
    );
  }
}


