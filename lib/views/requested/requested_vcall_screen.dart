import 'package:astroyoni/controller/astrologers/astrologer_controller.dart';
import 'package:astroyoni/utils/skeleton/astrologer_card.dart';
import 'package:astroyoni/views/widgets/astrologer_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RequestedVideoCallScreen extends StatelessWidget {
   RequestedVideoCallScreen({super.key});

  final AstrologerController controller = Get.find<AstrologerController>();
  @override
  Widget build(BuildContext context) {
    controller.getAllVideoCallReq();
    return SingleChildScrollView(
      child: Column(
        children: [
          Obx(() {
            if (controller.isLoadingVCall.value) {
             return ListView.builder(
               physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                      itemCount: 10,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      itemBuilder: (_, index) =>
                          const AstrologerCardSkeleton());
            } else if (controller.videoCallReqList.value.data == null ||
                controller.videoCallReqList.value.data!.isEmpty) {
              return const Center(child: Text("No Requested Video Calls"));
            }
            return ListView.builder(
              shrinkWrap: true,
              itemCount: controller.videoCallReqList.value.data!.length,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemBuilder: (_, index) => AstrologerRequestedCard(
                serviceType: 'video',
                onTap: (){
                  controller.updateBookingStatus(id: controller.videoCallReqList.value.data![index].id.toString());
                },
                astro: controller.videoCallReqList.value.data![index].astrologer!,
                
              ),
            );
          })
        ],
      ),
    );
  }
}