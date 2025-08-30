import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/data/common/images/custom_image.dart';
import 'package:astroyoni/data/common/phone_number_widget.dart';
import 'package:astroyoni/views/main/main_screen.dart';
import 'package:astroyoni/views/mobile_input_screen.dart';
import 'package:astroyoni/views/settings/privacy_policy_screen.dart';
import 'package:astroyoni/views/settings/terms_screen.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/gestures.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:upgrader/upgrader.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return UpgradeAlert(
        showIgnore: true,
        showLater: true,
        showReleaseNotes: false,
        barrierDismissible: false,
        upgrader: Upgrader(
          durationUntilAlertAgain: const Duration(seconds: 5),
        ),
        child: Scaffold(
          backgroundColor: const Color(0xFFFDF0E6),
          body: Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                    "assets/images/login_screen_bg.png"), // apni image path
                fit: BoxFit.cover, // pura screen cover karega
              ),
            ),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Align(
                      alignment: Alignment.topRight,
                      child: TextButton(
                        onPressed: () => Get.to(() => MainScreen()),
                        child: const CustomText(
                          textKey: "Skip",
                          color: Colors.deepOrange,
                          fontSize: 20,
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  // Center(
                  //   child: CustomImage(
                  //     imageUrl: "assets/images/logo.png",
                  //     height: 200,
                  //     fit: BoxFit.contain,
                  //     width: Get.width,
                  //   ),
                  // ),
                  const Spacer(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 10.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const CustomText(
                                textKey: "Your trusted platform\nwith experts",
                                fontSize: 28,
                                maxLine: 2,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.primaryColor,
                              ),
                              const SizedBox(height: 8),
                              CustomText(
                                  textKey: "Connect with qualified gurus",
                                  color: Colors.brown[400]),
                              const SizedBox(height: 20),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 40, horizontal: 20),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(30),
                                topRight: Radius.circular(30)),
                          ),
                          child: Column(
                            children: [
                              PhoneNumberWidget(
                                  controller: TextEditingController(),
                                  onTap: () {
                                    Get.to(() => const MobileInputScreen());
                                  }),
                              const SizedBox(height: 8),
                              RichText(
                                  text: TextSpan(
                                text: 'By signing up, you agree to our ',
                                style: const TextStyle(color: Colors.grey),
                                children: [
                                  TextSpan(
                                    text: 'Terms of Use',
                                    style: const TextStyle(color: Colors.blue),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        Get.to(() =>
                                            const TermsAndConditionsScreen()); // Replace with your actual screen
                                      },
                                  ),
                                  const TextSpan(text: ' and '),
                                  TextSpan(
                                    text: 'privacy policy',
                                    style: const TextStyle(color: Colors.blue),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        Get.to(() =>
                                            const PrivacyPolicyScreen()); // Replace with your actual screen
                                      },
                                  ),
                                ],
                              )),
                              const SizedBox(height: 20),
                              const Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Column(children: [
                                    Icon(
                                      Icons.verified,
                                      color: Colors.green,
                                      size: 40,
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    CustomText(
                                        textKey: "Verified Astrologers",
                                        color: AppTheme.primaryColor,
                                        fontSize: 10),
                                  ]),
                                  Column(children: [
                                    Icon(
                                      Icons.lock,
                                      color: Colors.red,
                                      size: 40,
                                    ),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    CustomText(
                                      textKey: "100% Privacy",
                                      fontSize: 10,
                                      color: AppTheme.primaryColor,
                                    ),
                                  ]),
                                  Column(children: [
                                    Icon(Icons.emoji_emotions,
                                        size: 40, color: Colors.orange),
                                    SizedBox(
                                      height: 10,
                                    ),
                                    CustomText(
                                        textKey: "Happy Customers",
                                        color: AppTheme.primaryColor,
                                        fontSize: 10),
                                  ]),
                                ],
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ));
  }
}
