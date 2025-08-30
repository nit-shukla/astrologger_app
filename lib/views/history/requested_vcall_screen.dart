import 'package:astroyoni/controller/booking/booking_controller.dart';
import 'package:astroyoni/views/history/custom_hsitory_tile.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RequestedVideoCallScreen extends StatelessWidget {
  RequestedVideoCallScreen({super.key});

  final BookingController controller = Get.find<BookingController>();

  @override
  Widget build(BuildContext context) {
    controller.getAllVideoCallReq(); 
    return Scaffold(
      body: Obx(() {
        if (controller.isLoadingVCall.value) {
          return const Center(child: CircularProgressIndicator(color: AppTheme.primaryColor,));
        } else if (controller.videoCallReqList.value.data == null ||
          controller.videoCallReqList.value.data!.isEmpty) {
          return const Center(child: Text("No Video Call History"));
        }

        return ListView.builder(
          itemCount: controller.videoCallReqList.value.data!.length,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          itemBuilder: (_, index) => CustomHistoryTile(
                
                booking: controller.videoCallReqList.value.data![index],
              ),
        );
      }),
    );
  }
}
