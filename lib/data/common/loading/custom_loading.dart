
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


void showCustomLoading({String message = 'Please wait...'}) {
  if (Get.isDialogOpen ?? false) return;

  showDialog(
    context: Get.overlayContext ?? Get.context!,
    barrierDismissible: false,
    builder: (context) {
      return Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 15),
            height: 85,
            width: Get.width,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(0),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min, 
              children: [
                const SizedBox(
                  width: 40,
                  height: 40,
                  child: CircularProgressIndicator(
                    color: AppTheme.primaryColor,
                  ),
                ),
                const SizedBox(width: 16),
                Flexible(
                  child: CustomText(
                    textKey:  message,
                    color: AppTheme.black,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}


void dismissCustomLoading() {
  Navigator.of(Get.context!, rootNavigator: true).pop();
}

