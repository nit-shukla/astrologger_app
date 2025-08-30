import 'package:astroyoni/controller/booking/booking_controller.dart';
import 'package:astroyoni/data/models/bookings/get_requested_booking_model.dart';
import 'package:astroyoni/views/history/custom_hsitory_tile.dart';
import 'package:astroyoni/views/theme/app_theme.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RequestedCallHistoryScreen extends StatelessWidget {
  RequestedCallHistoryScreen({super.key});

  final BookingController controller = Get.put(BookingController());
  
  @override
  Widget build(BuildContext context) {
    controller.getAllCallReq(); // Ensure this doesn't trigger repeatedly in build
    return Scaffold(
      body: Obx(() {
        if (controller.isLoadingCall.value) {
          return const Center(
            child: CircularProgressIndicator(color: AppTheme.primaryColor),
          );
        } else if (controller.callReqList.value.data == null ||
            controller.callReqList.value.data!.isEmpty) {
          return  const Center(child: Text("No Call History"));
        }

        return ListView.builder(
          itemCount: controller.callReqList.value.data?.length ?? 0,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          itemBuilder: (_, index) => CustomHistoryTile(
                
                booking: controller.callReqList.value.data?[index] ?? SingleRequestBooking(),
              ),
        );
      }),
    );
  }
}
