import 'dart:convert';

import 'package:astroyoni/controller/auth/signup_controller.dart';
import 'package:astroyoni/controller/wallet/wallet_controller.dart';
import 'package:astroyoni/data/api_handler/network_handler.dart';
import 'package:astroyoni/data/common/loading/custom_loading.dart';
import 'package:astroyoni/data/local/remote_urls.dart';
import 'package:astroyoni/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class PaymentController extends GetxController {
  late Razorpay razorpay;

  Future<bool> getOrderId(String amount) async {
    showCustomLoading();
    try {
      final res = await NetworkHandler.post(
          endPoint: RemoteUrls.orderId,
          body: {"amount": amount},
          isAuthToken: true);
      final data = jsonDecode(res.body);
      if (res.statusCode == 200) {
        dismissCustomLoading();
        print("res = $data");
        final orderId = data['order_id'];
        final mainAmount = data['amount'];  
        var options = {
          'key': 'rzp_live_R8iuFKLVznisvA',
          'amount': mainAmount,
          'order_id': orderId,
          'name': 'Astroyoni',
          'description': 'Wallet Recharge',
          'prefill': {
            'contact': authController.userModel.value?.phoneNo ?? '',
            'email': authController.userModel.value?.email ?? '',
          },
          'theme': {'color': '#ef7039'},
        };
        print("option = $options");

        razorpay.open(options);
        return true;
      } else {
        dismissCustomLoading();
        return false;
      }
    } catch (e) {
      dismissCustomLoading();
      rethrow;
    }
  }

  late Function(PaymentSuccessResponse) _onPaymentSuccessCallback;
  final walletController = Get.put(WalletController());
  AuthController authController = Get.put(AuthController());
  @override
  void onInit() {
    super.onInit();
    razorpay = Razorpay();
    razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  void initiatePayment({
    required double amount,
    required Function(PaymentSuccessResponse) onSuccess,
  }) {
    try {
      _onPaymentSuccessCallback = onSuccess;
      getOrderId(amount.toString());
    } catch (e) {
      Get.snackbar("Error", "Unable to start payment process.");
    }
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    if (_onPaymentSuccessCallback != null) {
      _onPaymentSuccessCallback(response);
    } else {
      
    }
  }

  void _handlePaymentError(PaymentFailureResponse response) {
   
       Utils.showToast("Payment Failed , Please try again." , isSuccess: false);
  }

  void _handleExternalWallet(ExternalWalletResponse response) {}

  @override
  void onClose() {
    razorpay.clear();
    super.onClose();
  }
}
