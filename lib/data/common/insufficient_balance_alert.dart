import 'package:astroyoni/data/common/button/common_btn.dart';
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/views/wallet/wallet_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

void showInsufficientBalanceDialog({required String availableBalance}) {
  Get.dialog(
    AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      contentPadding: const EdgeInsets.all(24),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          const CustomTitleText(
            textKey:  'Insufficient Wallet Balance',
            
          ),

          const SizedBox(height: 16),

          // Balance Box
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(12),
              color: Colors.grey.shade50,
            ),
            child: CustomText(
              textKey: 'Available Balance    ₹$availableBalance',
              
            ),
          ),

          const SizedBox(height: 24),

          // Buttons
           Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Cancel Button
              Expanded(
                child: CommonBtn(
                  onPressed: (){
                    Get.back();
                  },
                  borderColor: Colors.black12,
                  bgColor: Colors.white,
                  textColor: Colors.black,
                  text: 'Cancel')
              ),

              const SizedBox(width: 12),

              // Recharge Button
              Expanded(
                child: CommonBtn(text: 'Recharge' , 
                 onPressed: (){
                  Get.back();
                  Get.to(()=>WalletScreen());
                 },
                )
              ),
            ],
          ),
        ],
      ),
    ),
  );
}


void showCallDeclinedDialog({required String body}) {
  Get.dialog(
    AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      contentPadding: const EdgeInsets.all(24),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          CustomTitleText(
            textAlign: TextAlign.center,
            fontSize: 15,
            textKey: body,
          ),

          const SizedBox(height: 24),

          // OK Button
          
              Center(
                child: SizedBox(
                  width: 140,
                  child: CommonBtn(
                    text: 'OK',
                    onPressed: () {
                      Get.back(); 
                    },
                  ),
                          ),
              ),
        ],
      ),
    ),
  );
}
