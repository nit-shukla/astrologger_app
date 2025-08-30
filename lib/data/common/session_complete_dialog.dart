import 'package:astroyoni/data/common/button/common_btn.dart';
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showBookingCompletedDialog({
  String? title,
  String? message,
}) {
  showDialog(
    context: Get.context!,
    builder: (_) => Dialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ✅ Green Check Circle
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.green.withOpacity(0.1),
              ),
              padding: const EdgeInsets.all(16),
              child: const Icon(
                Icons.check_circle,
                color: Colors.green,
                size: 48,
              ),
            ),
            const SizedBox(height: 24),

            // 📝 Title
             CustomText(
             textKey: title ?? "Booking is Completed",
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 12),

            // 📄 Subtitle
             CustomText(
              textKey: message ?? "You have successfully completed the session.",
                fontSize: 16,
                color: Colors.black54,
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 24),

            // 👌 Okay Button
            CommonBtn(
              text: 'Okay',
              borderColor: Colors.green,
              bgColor: Colors.green,
              onPressed: (){
                Get.back();
              },
            )
          ],
        ),
      ),
    ),
  );
}
