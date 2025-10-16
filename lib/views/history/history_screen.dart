import 'package:astroyoni/controller/booking/booking_controller.dart';
import 'package:astroyoni/controller/wallet/wallet_controller.dart';
import 'package:astroyoni/data/common/app_bar/additional_app_bar.dart';
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/data/common/no_data_widget.dart';
import 'package:astroyoni/utils/utils.dart';
import 'package:astroyoni/views/history/request_chat_screen.dart';
import 'package:astroyoni/views/history/requested_call_screen.dart';
import 'package:astroyoni/views/history/requested_vcall_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import '../theme/app_theme.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {

  BookingController controller = Get.put(BookingController());
  @override
  void initState() {
    super.initState();
 
  }

 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AdditionalAppBar(
        title: 'History',

        // action: [
        //   if(controller.tabController.index !=0 )
        //    PopupMenuButton<String>(
        //     shape: RoundedRectangleBorder(
        //       borderRadius: BorderRadius.circular(16),
        //     ),
        //     elevation: 8,
        //     color: Colors.white,
        //     offset: const Offset(0, 40),
        //     icon: const Icon(Iconsax.filter, size: 24, color: Colors.black),
        //     onSelected: (value) {
        //       controller.selectedStatus.value = value;
        //      if(controller.tabController.index  ==0){
        //        controller.getAllCallReq();
        //      }else if(controller.tabController.index  ==1  ){
        //       controller.getAllChatReq(); 
        //      }else{
        //        controller.getAllCallReq();
        //      }
        //     },
        //     itemBuilder: (context) => [
        //       // const PopupMenuItem(
        //       //   value: 'pending',
        //       //   child: Row(
        //       //     children: [
        //       //       Icon(Icons.hourglass_empty, color: Colors.orange, size: 20),
        //       //       SizedBox(width: 10),
        //       //       Text('Pending'),
        //       //     ],
        //       //   ),
        //       // ),
        //       const PopupMenuItem(
        //         value: 'confirmed',
        //         child: Row(
        //           children: [
        //             Icon(Icons.check_circle, color: Colors.blue, size: 20),
        //             SizedBox(width: 10),
        //             Text('Confirmed'),
        //           ],
        //         ),
        //       ),
        //       const PopupMenuItem(
        //         value: 'completed',
        //         child: Row(
        //           children: [
        //             Icon(Icons.done_all, color: Colors.green, size: 20),
        //             SizedBox(width: 10),
        //             Text('Completed'),
        //           ],
        //         ),
        //       ),
        //       const PopupMenuItem(
        //         value: 'cancelled',
        //         child: Row(
        //           children: [
        //             Icon(Icons.cancel, color: Colors.red, size: 20),
        //             SizedBox(width: 10),
        //             Text('Cancelled'),
        //           ],
        //         ),
        //       ),
        //     ],
        //   ),
        //   width10,
        // ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Tab Bar
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: SizedBox(
              
              child: TabBar(
                controller: controller.tabController,
                indicatorColor: AppTheme.primaryColor,
                //const Color(0xFFB84318),
                labelColor: AppTheme.primaryColor,
                //const Color(0xFFB84318),
                unselectedLabelColor: Colors.grey,
                indicatorSize: TabBarIndicatorSize.tab,
                labelPadding: const EdgeInsets.symmetric(horizontal: 14),
                labelStyle: const TextStyle( // selected tab style
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
                tabs: const [
                  Tab(text: 'Chat'),
                  Tab(text: 'Call'),
                  Tab(text: 'Video'),
                  Tab(text: 'Wallet'),
                ],
              ),
            ),
          ),
          
          // Tab Bar View
          Expanded(
            child: TabBarView(

              controller: controller.tabController,
              children:  [
                RequestedChatHistoryScreen(),
                RequestedCallHistoryScreen(),
                RequestedVideoCallScreen(),
                const WalletHistoryTab(),

              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Wallet History Tab
class WalletHistoryTab extends StatefulWidget {
  const WalletHistoryTab({super.key});

  @override
  State<WalletHistoryTab> createState() => _WalletHistoryTabState();
}

class _WalletHistoryTabState extends State<WalletHistoryTab> {
  final WalletController _walletController = Get.put(WalletController());
  
  @override
  void initState() {
    super.initState();
    _walletController.getTxnHistory();  
  }
  
  @override
  Widget build(BuildContext context) {
    

    return Obx((){
      if(_walletController.isLoadingTxn.value){
        return const Center(child: CircularProgressIndicator(),);
      }else if(_walletController.txnHistory.value.data==null || _walletController.txnHistory.value.data!.isEmpty ){
        return const NoDataWidget(icon: Iconsax.transaction_minus, title: 'No Transaction History');
      }
      return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _walletController.txnHistory.value.data?.length,
      itemBuilder: (context, index) {
        final transaction = _walletController.txnHistory.value.data?[index];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          child: ListTile(
            title: CustomText(textKey: transaction?.meta?.first?.massage ?? '',fontSize: 14,),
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
          )
        );
      },
    ); 
    });
    
  }
}
