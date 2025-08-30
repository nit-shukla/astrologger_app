import 'package:astroyoni/controller/astrologers/astrologer_controller.dart';
import 'package:astroyoni/utils/skeleton/astrologer_card.dart';
import 'package:astroyoni/views/widgets/astrologer_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RequestedChatScreen extends StatelessWidget {
  RequestedChatScreen({super.key});
  final AstrologerController controller = Get.find<AstrologerController>();
  @override
  Widget build(BuildContext context) {
    controller.getAllChatReq();
    return SingleChildScrollView(
      child: Column(
        children: [
          Obx(() {
            if (controller.isLoadingChat.value) {
              return ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemCount: 10,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  itemBuilder: (_, index) => const AstrologerCardSkeleton());
            } else if (controller.chatReqList.value.data == null ||
                controller.chatReqList.value.data!.isEmpty) {
              return const Center(child: Text("No Requested Chat"));
            }
            return ListView.builder(
              shrinkWrap: true,
              itemCount: controller.chatReqList.value.data!.length,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemBuilder: (_, index) => AstrologerRequestedCard(
                serviceType: 'chat',
                onTap: () {
                  controller.updateBookingStatus(
                      id: controller.chatReqList.value.data![index].id
                          .toString());
                },
                astro: controller.chatReqList.value.data![index].astrologer!,
              ),
            );
          })
        ],
      ),
    );
  }
}
