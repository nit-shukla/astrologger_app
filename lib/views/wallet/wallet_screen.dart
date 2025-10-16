import 'package:astroyoni/controller/auth/signup_controller.dart';
import 'package:astroyoni/controller/payment/payment_controller.dart';
import 'package:astroyoni/controller/wallet/wallet_controller.dart';
import 'package:astroyoni/data/common/app_bar/additional_app_bar.dart';
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:astroyoni/views/wallet/recharge_history_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class WalletScreen extends StatelessWidget {
  final TextEditingController amountController = TextEditingController();
  PaymentController paymentController = Get.put(PaymentController());
  WalletController wallet = Get.put(WalletController());
  WalletScreen({super.key});
  AuthController authController = Get.put(AuthController());
  @override
  Widget build(BuildContext context) {
    authController.getProfile();
    return Scaffold(
      appBar: const AdditionalAppBar(
        contentColor: Color(0xFFB84318),
        title: 'My Wallet',
        bgColor: Color(0xFFFFE0CC),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Top Wallet Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 24),
              decoration: const BoxDecoration(
                color: Color(0xFFFFE0CC),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(20),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  const CustomText(
                    textKey: "Current Balance",
                    fontSize: 16,
                    color: Color(0xFFB84318),
                  ),
                  const SizedBox(height: 8),
                  Obx(
                    () => CustomText(
                      textKey:
                          "₹ ${authController.userModel.value?.walletBalance}",
                      fontSize: 40,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFFB84318),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CustomText(
                      textKey: "Add Money to Wallet",
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                    const SizedBox(height: 10),

                    // Enter Amount Box
                    SizedBox(
                      width: 200,
                      child: TextField(
                        controller: amountController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: "Enter Amount",
                          border: OutlineInputBorder(
                            borderSide:
                                const BorderSide(color: AppTheme.primaryColor),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 14),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // OR Divider
                    const Row(
                      children: [
                        Expanded(child: Divider()),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8.0),
                          child: CustomText(textKey: "or"),
                        ),
                        Expanded(child: Divider()),
                      ],
                    ),

                    const SizedBox(height: 16),
                    const CustomText(
                      textKey: "Choose from the available recharge pack",
                      color: Colors.grey,
                    ),
                    const SizedBox(height: 12),

                    // Recharge Packs
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        for (var amount in [
                          500,
                          1000,
                          2000,
                          5000,
                          10000,
                          15000
                        ])
                          SizedBox(
                           // width: Get.width * 0.27,
                            height: 45,
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.black87,
                                side: const BorderSide(color: Colors.grey),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),

                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              ),

                              onPressed: () {
                                amountController.text = amount.toString();
                              },
                              child: CustomText(
                                textKey: "₹$amount",
                                fontSize: 14,maxLine: 1,
                              ),
                            ),
                          ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Recharge History
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const CustomText(
                        textKey: "Recharge History",
                        fontWeight: FontWeight.w500,
                      ),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RechargeHistoryPage(),
                        ),
                      ),
                    ),

                    const SizedBox(height: 70),

                    // Add Money Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {
                          paymentController.initiatePayment(
                              amount: double.parse(
                                  amountController.text.toString()),
                              onSuccess: (response) {
                                print("✅ Payment Success!");
                                print("PaymentId: ${response.paymentId}");
                                print("OrderId: ${response.orderId}");
                                print("Signature: ${response.signature}");
                                print("SuccessComint ");
                                wallet.updateBalance(
                                    orderId: response.orderId,
                                    paymentId: response.paymentId,
                                    signature: response.signature,
                                    amountController.text.toString());
                              });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF27938),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const CustomText(
                          textKey: "Add money",
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
          ], // Nikhil Sahu
        ),
      ),
    );
  }
}
