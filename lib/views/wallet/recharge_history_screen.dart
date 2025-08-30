import 'package:astroyoni/controller/wallet/wallet_controller.dart';
import 'package:astroyoni/data/common/app_bar/additional_app_bar.dart';
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/data/common/no_data_widget.dart';
import 'package:astroyoni/utils/utils.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class RechargeHistoryPage extends StatefulWidget {
  const RechargeHistoryPage({super.key});

  @override
  State<RechargeHistoryPage> createState() => _RechargeHistoryPageState();
}

class _RechargeHistoryPageState extends State<RechargeHistoryPage> {
  
  WalletController _walletController = Get.put(WalletController());
  @override
  void initState() {
    super.initState();
    _walletController.getTxnHistory(type: "deposit");
  }
  @override
  Widget build(BuildContext context) {
    
    
    return Scaffold(
      appBar: const AdditionalAppBar(title: 'Recharge History',),
      body: Obx((){
      if(_walletController.isLoadingTxn.value){
        return const Center(child: CircularProgressIndicator(color: AppTheme.primaryColor,),);
      }else if(_walletController.txnHistory.value.data==null || _walletController.txnHistory.value.data!.isEmpty ){
        return  const Center(child: NoDataWidget(icon: Iconsax.transaction_minus, title: 'No Recharge History'));
      }
      return ListView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: _walletController.txnHistory.value.data?.length,
      itemBuilder: (context, index) {
        final transaction = _walletController.txnHistory.value.data?[index];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 5.0),
          child:ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 10),
            title: CustomText(textKey: transaction?.meta?.first.massage ?? '',fontSize: 14,),
            subtitle: CustomText(textKey: Utils.getDateTimeInFormOfDDMMYY(dateTimeValue: transaction?.createdAt) ?? ''),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                CustomText(
                  textKey:  "₹ ${transaction?.amount ?? ''}",
                  fontWeight: FontWeight.w500,
                  color:  transaction?.type=='Deposit' ? Colors.green : Colors.red,
                ),
                const SizedBox(height: 4),
                CustomText(
                  textKey: transaction?.type ?? '',
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ],
            ),
          ));
      },
    ); 
    }));
  }
}
