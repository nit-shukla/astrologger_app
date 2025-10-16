
import 'package:astroyoni/controller/auth/signup_controller.dart';
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class OtpScreen extends StatefulWidget {
  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final AuthController controller = Get.find();
  final TextEditingController otpController = TextEditingController();

  @override
  void dispose() {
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
              textKey: "Enter OTP Code",
              fontSize: 22,
              fontWeight: FontWeight.w500,
            ),
            const SizedBox(height: 4),
            CustomText(
              textKey: "Code has been sent to +91 ${controller.phoneNumber}",
              fontSize: 14,
              color: Colors.black45,
            ),
            // Obx(() => CustomText(
            //   textKey: "Your Otp is :  ${controller.otpCode.value}",
            //   fontSize: 14,
            //   color: Colors.black45,
            // )),
            const SizedBox(height: 25),
            SizedBox(
              width: Get.width * 0.75,
              child: PinCodeTextField(
                appContext: context,
                length: 6,
                controller: otpController,
                autoFocus: true,
                keyboardType: TextInputType.number,
                onChanged: (value) {},
                onCompleted: (value){
                  print("value = $value");
                  controller.verifyOtp(value);
                },
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(8),
                  fieldHeight: 50,
                  fieldWidth: 40,
                  activeColor: Colors.deepOrange,
                  selectedColor: Colors.orangeAccent,
                  inactiveColor: Colors.grey.shade200,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const CustomText(textKey: "Didn't receive the OTP? "),
                GestureDetector(
                  onTap: () {
                    controller.sendOtp();
                  },
                  child: const CustomText(
                    textKey: "Resend Code",
                    color: AppTheme.primaryColor,
                    fontWeight: FontWeight.w500,
                  ),
                )
              ],
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  controller.verifyOtp(otpController.text);
                  print("otp = ${otpController.text}");
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.primaryColor,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const CustomText(
                  textKey: "Verify & Continue",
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
