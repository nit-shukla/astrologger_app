import 'package:astroyoni/controller/astrologers/astrologer_controller.dart';
import 'package:astroyoni/controller/auth/signup_controller.dart';
import 'package:astroyoni/data/common/no_data_widget.dart';
import 'package:astroyoni/data/common/sized_box.dart';
import 'package:astroyoni/data/common/skill_filter_list.dart';
import 'package:astroyoni/data/models/filter_model.dart';
import 'package:astroyoni/data/services/socket/socket_service.dart';
import 'package:astroyoni/data/services/zego/audio/audio_call_controller.dart';
import 'package:astroyoni/utils/skeleton/astrologer_card.dart';
import 'package:astroyoni/views/widgets/astrologer_card.dart';
import 'package:astroyoni/views/widgets/custom_carousel.dart';
import 'package:astroyoni/views/widgets/filter_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class VideoScreen extends StatefulWidget {
  const VideoScreen({super.key});

  @override
  State<VideoScreen> createState() => _VideoScreenState();
}

class _VideoScreenState extends State<VideoScreen> {
  final ScrollController _scrollController = ScrollController();
  final AstrologerController controller = Get.put(AstrologerController());
  final AudioCallController callController = Get.put(AudioCallController());
  final AuthController auth = Get.find();

  @override
  void initState() {
    super.initState();
    _init();
    controller.getAllVideoCallReq();
    controller.getAstrologersForVideo(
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
      if (controller.currentPageForVideo.value <
              controller.lastPageForVideo.value &&
          !controller.isLoadMoreForVideo.value) {
        controller.getAstrologersForVideo(
          FilterModel(expertises: [controller.selectedSkill.value.toString()]),
          page: controller.currentPageForVideo.value + 1,
          isLoadMore: true,
        );
      }
    }
  }

  Future<void> _init() async {
    if (auth.bannerData.value.data != null) {
      auth.getBannerData();
    }
    if (await auth.isLoggedIn()) {
      await auth.getProfile();
      auth.getProfile();
      callController.initZego();
      EchoService.initialize();
    }
  }

  void _showFilterBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(0)),
      ),
      builder: (_) => const FilterBottomSheet(serviceType: 'video'),
    );
  }

  Future<void> _refreshAstrologers() async {
    controller.getAllVideoCallReq();
    await controller.getAstrologersForVideo(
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
              print("SkillSekev = $skill");
              controller.selectedSkill.value = skill ?? 0;

              final newFilter = FilterModel(
                expertises: [controller.selectedSkill.value.toString()],
              );

              controller.selectedFilter.value = newFilter;
              controller.getAstrologersForVideo(FilterModel(
                  expertises: [controller.selectedSkill.value.toString()]));
            },
          ),
          height10,
          controller.isLoadingForVideo.value &&
                  controller.videoAstroListItems.isEmpty
              ? Expanded(
                  child: ListView.builder(
                    itemCount: 10,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    itemBuilder: (_, index) => const AstrologerCardSkeleton(),
                  ),
                )
              : controller.videoAstroListItems.isEmpty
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
                          itemCount: controller.videoAstroListItems.length +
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
                                controller.videoAstroListItems.length + 1) {
                              return controller.isLoadMoreForVideo.value
                                  ? const Padding(
                                      padding: EdgeInsets.all(16.0),
                                      child: Center(
                                          child: CircularProgressIndicator()),
                                    )
                                  : const SizedBox.shrink();
                            }
                            return AstrologerVideoCard(
                              astro: controller.videoAstroListItems[index - 1],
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
