import 'package:astroyoni/controller/booking/booking_controller.dart';
import 'package:astroyoni/views/history/custom_hsitory_tile.dart';
import 'package:astroyoni/views/theme/app_theme.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RequestedChatHistoryScreen extends StatefulWidget {
  RequestedChatHistoryScreen({super.key});

  @override
  State<RequestedChatHistoryScreen> createState() => _RequestedChatScreenState();
}

class _RequestedChatScreenState extends State<RequestedChatHistoryScreen> {
  final BookingController controller = Get.put(BookingController());
  @override
  void initState() {
    super.initState();
    controller.getAllChatReq();
    
  }
  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Obx(() {
      if (controller.isLoadingChat.value) {
        return SizedBox(
          height: screenHeight,
          child: const Center(child: CircularProgressIndicator(color: AppTheme.primaryColor,)),
        );
      } else if (controller.chatReqList.value.data == null ||
          controller.chatReqList.value.data!.isEmpty) {
        return SizedBox(
          height: screenHeight,
          child:  const Center(child: Text("No Chat History")),
        );
      }

      return SingleChildScrollView(
        child: Column(
          children: [
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.chatReqList.value.data!.length,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemBuilder: (_, index) => CustomHistoryTile(
                
                booking: controller.chatReqList.value.data![index],
              ),
            ),
          ],
        ),
      );
    });
  }
}
