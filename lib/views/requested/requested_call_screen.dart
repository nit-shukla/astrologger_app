
import 'package:astroyoni/controller/astrologers/astrologer_controller.dart';
import 'package:astroyoni/utils/skeleton/astrologer_card.dart';
import 'package:astroyoni/views/widgets/astrologer_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RequestedCallScreen extends StatelessWidget {
   RequestedCallScreen({super.key});

  final AstrologerController controller = Get.find<AstrologerController>();
  @override
  Widget build(BuildContext context) {
    controller.getAllCallReq();
    return SingleChildScrollView(
      child: Column(
        children: [
          Obx(() {
            if (controller.isLoadingCall.value) {
              return ListView.builder(
                 physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                      itemCount: 10,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      itemBuilder: (_, index) =>
                          const AstrologerCardSkeleton());
            } else if (controller.callReqList.value.data == null ||
                controller.callReqList.value.data!.isEmpty) {
              return const Center(child: Text("No Requested Calls"));
            }
            return ListView.builder(
              shrinkWrap: true,
              itemCount: controller.callReqList.value.data!.length,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemBuilder: (_, index) => AstrologerRequestedCard(
                serviceType: 'call',
                onTap: (){
                  controller.updateBookingStatus(id: controller.callReqList.value.data![index].id.toString());
                },
                astro: controller.callReqList.value.data![index].astrologer!,
  
              ),
            );
          })
        ],
      ),
    );
  }
}