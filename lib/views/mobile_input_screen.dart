
import 'package:astroyoni/controller/auth/signup_controller.dart';
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/data/common/phone_number_widget.dart';
import 'package:astroyoni/views/settings/privacy_policy_screen.dart';
import 'package:astroyoni/views/settings/terms_screen.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MobileInputScreen extends StatefulWidget {
  const MobileInputScreen({super.key});

  @override
  State<MobileInputScreen> createState() => _MobileInputScreenState();
}

class _MobileInputScreenState extends State<MobileInputScreen> {
  final AuthController controller = Get.find();
  final TextEditingController phoneController = TextEditingController();

  bool isPhoneValid = false;

  @override
  void initState() {
    super.initState();
    phoneController.addListener(() {
      setState(() {
        isPhoneValid = phoneController.text.trim().isNotEmpty;
      });
    });
  }

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Get.back(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            const CustomText(
              textKey: "Enter your mobile number!",
              fontSize: 22,
              fontWeight: FontWeight.w500,
            ),
            const SizedBox(height: 15),
            PhoneNumberWidget(controller: phoneController),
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
                                      const TermsAndConditionsScreen(
                                        url: "https://www.astroyoni.com/privacy-policy",
                                        title: "Terms and Conditions",
                                      )); // Replace with your actual screen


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
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isPhoneValid
                    ? () {
                         controller.phoneNumber.value = phoneController.text;
                         controller.sendOtp();
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isPhoneValid
                      ? AppTheme.primaryColor
                      : Colors.deepOrange.shade100,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const CustomText(
                  textKey: "GET OTP",
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
