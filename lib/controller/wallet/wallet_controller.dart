import 'dart:convert';

import 'package:astroyoni/controller/auth/signup_controller.dart';
import 'package:astroyoni/data/api_handler/network_handler.dart';
import 'package:astroyoni/data/common/loading/custom_loading.dart';
import 'package:astroyoni/data/local/local_data_source.dart';
import 'package:astroyoni/data/local/remote_urls.dart';
import 'package:astroyoni/data/models/wallet/txn_history_model.dart';
import 'package:astroyoni/data/models/wallet/wallet_res_model.dart';
import 'package:astroyoni/utils/utils.dart';
import 'package:get/get.dart';

class WalletController extends GetxController {
  RxBool isLoading = false.obs;
  // final wallet = WalletModel().obs;
  final balance = 0.0.obs;
  final walletData = "";
  AuthController auth = Get.put(AuthController());

  Future<void> updateBalance(String amount,
      {String? paymentId, String? orderId, String? signature}) async {
    try {
      showCustomLoading();
      final body = {
        "amount": amount,
        "meta": {
          "massage": "Balance added by payment gateway",
          "data": {
            "gatway_name":"Razorpay",
            "payment_id": paymentId,
            "order_id": orderId,
            "signature": signature
          }
        },
      };
      print("body = $body");
      final resp = await NetworkHandler.post(
          endPoint: RemoteUrls.updateWallet, isAuthToken: true, body: body);

      final respData = jsonDecode(resp.body);
      if (resp.statusCode == 200) {
        dismissCustomLoading();
        final walletBal = WalletResModel.fromJson(respData);
        LocalDataSource.saveUserBalance(
            balance: walletBal.balance?.balance ?? '0');
        auth.wallet.value = walletBal.balance?.balance ?? '0';
        auth.getProfile();
        Utils.showToast('Balance updated successfully');
      } else {
        // Utils.showToast(respData['error']);
        dismissCustomLoading();
      }
    } catch (e) {
      dismissCustomLoading();
      Utils.showErrorToast();
    }
  }

  var txnHistory = WalletHistoryModel().obs;
  RxBool isLoadingTxn = false.obs;
  Future<void> getTxnHistory({String? type}) async {
    try {
      String url = RemoteUrls.getTxnHistory;
      if (type != null) {
        url = "$url?type=$type";
      }
      isLoadingTxn.value = true;
      final resp = await NetworkHandler.get(
        endPoint: url,
        isAuthToken: true,
      );

      final respData = jsonDecode(resp.body);
      if (resp.statusCode == 200) {
        isLoadingTxn.value = false;
        final txn = WalletHistoryModel.fromJson(respData);
        txnHistory.value = txn;
      } else {
        isLoadingTxn.value = false;
      }
    } catch (e) {
      isLoadingTxn.value = false;
      Utils.showErrorToast();
    }
  }
}
