import 'package:astroyoni/controller/astrologers/astrologer_controller.dart';
import 'package:astroyoni/data/common/no_data_widget.dart';
import 'package:astroyoni/data/common/sized_box.dart';
import 'package:astroyoni/data/common/skill_filter_list.dart';
import 'package:astroyoni/data/models/filter_model.dart';
import 'package:astroyoni/utils/skeleton/astrologer_card.dart';
import 'package:astroyoni/views/widgets/astrologer_card.dart';
import 'package:astroyoni/views/widgets/custom_carousel.dart';
import 'package:astroyoni/views/widgets/filter_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}
class _ChatScreenState extends State<ChatScreen> {
  
  final ScrollController _scrollController = ScrollController();
  final AstrologerController controller = Get.put(AstrologerController());

  @override
  void initState() {
    super.initState();
    controller.getAllChatReq();
    controller.getOngoingAstrologersChat();
    controller.getAstrologersForChat(
        FilterModel(expertises: [controller.selectedSkill.value.toString()]));
    _scrollController.addListener(_scrollListener);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_scrollListener);
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollListener() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      if (controller.currentPageForChat.value <
              controller.lastPageForChat.value &&
          !controller.isLoadMoreForChat.value) {
        controller.getAstrologersForChat(
          FilterModel(expertises: [controller.selectedSkill.value.toString()]),
          page: controller.currentPageForChat.value + 1,
          isLoadMore: true,
        );
      }
    }
  }

  void _showFilterBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(0)),
      ),
      builder: (_) => const FilterBottomSheet(serviceType: 'chat'),
    );
  }

  Future<void> _refreshAstrologers() async {
    controller.getAllChatReq();
    controller.getOngoingAstrologersChat();
    await controller.getAstrologersForChat(
        FilterModel(expertises: [controller.selectedSkill.value.toString()]));
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Column(
        children: [
          const SizedBox(height: 8),
          SkillFilterChips(
            selectedSkillId: controller.selectedSkill.value,
            onFilterTap: () {
              _showFilterBottomSheet(context);
            },
            onSelected: (skill) {
              print("Skill Selected = $skill");
              controller.selectedSkill.value = skill ?? 0;
              final newFilter = FilterModel(
                expertises: [controller.selectedSkill.value.toString()],
              );
              controller.selectedFilter.value = newFilter;
              controller.getAstrologersForChat(FilterModel(
                  expertises: [controller.selectedSkill.value.toString()]));
            },
          ),
          height10,
          controller.isLoadingForChat.value &&
                  controller.chatAstroListItems.isEmpty
              ? Expanded(
                  child: ListView.builder(
                    itemCount: 10,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    itemBuilder: (_, index) => const AstrologerCardSkeleton(),
                  ),
                )
              : controller.chatAstroListItems.isEmpty
                  ? const Expanded(
                      child: Center(
                        child: NoDataWidget(
                          title: 'No astrologer found!',
                          subTitle: 'search again',
                          icon: Iconsax.box_remove,
                        ),
                      ),
                    )
                  : Expanded(
                      child: RefreshIndicator(
                        onRefresh: _refreshAstrologers,
                        child: ListView.builder(
                          controller: _scrollController,
                          itemCount: controller.chatAstroListItems.length +
                              2, // +1 for carousel, +1 for loading indicator
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          itemBuilder: (_, index) {
                            if (index == 0) {
                              return const Padding(
                                padding: EdgeInsets.only(top: 10.0, bottom: 10),
                                child: CustomCarousel(),
                              );
                            }
                            if (index ==
                                controller.chatAstroListItems.length + 1) {
                              return controller.isLoadMoreForChat.value
                                  ? const Padding(
                                      padding: EdgeInsets.all(16.0),
                                      child: Center(
                                          child: CircularProgressIndicator()),
                                    )
                                  : const SizedBox.shrink();
                            }
                            return AstrologerCard(
                              astro: controller.chatAstroListItems[index - 1],
                            );
                          },
                        ),
                      ),
                    )
        ],
      );
    });
  }
}
