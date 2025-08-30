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

class CallScreen extends StatefulWidget {
  const CallScreen({super.key});

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  final ScrollController _scrollController = ScrollController();
  final AstrologerController controller = Get.put(AstrologerController());
  AudioCallController callController = Get.put(AudioCallController());
  AuthController auth = Get.put(AuthController());
 
  Future<void> _init() async {
    if(auth.bannerData.value.data != null){
    auth.getBannerData();

    }
    if (await auth.isLoggedIn()) {
      await auth.getProfile();
      callController.initZego();
      EchoService.initialize();
    }
  }

  @override
  void initState() {
    super.initState();
    controller.getFavorites();
    _fetchAstrologers();
    _init();
    // Scroll listener for pagination
    _scrollController.addListener(() {
      print(
          "Scroll: ${_scrollController.position.pixels} / ${_scrollController.position.maxScrollExtent}");
      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 200 &&
          !controller.isLoadMoreForCall.value &&
          controller.currentPageForCall.value <
              controller.lastPageForCall.value) {
        print("Trigger pagination");
        _fetchAstrologers(
          page: controller.currentPageForCall.value + 1,
          isLoadMore: true,
        );
      }
    });
  }

  void _fetchAstrologers({int page = 1, bool isLoadMore = false}) {
    controller.getAstrologersForCall(
      FilterModel(expertises: [controller.selectedSkill.value.toString()]),
      page: page,
      isLoadMore: isLoadMore,
    );
  }

  void _showFilterBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(0)),
      ),
      builder: (_) => const FilterBottomSheet(serviceType: 'call'),
    );
  }

  Future<void> _refreshAstrologers() async {
    await controller.getAllCallReq();
    _fetchAstrologers();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Column(
        children: [
          const SizedBox(height: 8),
          SkillFilterChips(
            selectedSkillId: controller.selectedSkill.value,
            onFilterTap: () => _showFilterBottomSheet(context),
            onSelected: (skillId) {
              controller.selectedSkill.value = skillId ?? 0;
              controller.selectedFilter.value = FilterModel(
                expertises: [controller.selectedSkill.value.toString()],
              );
              _fetchAstrologers();
            },
          ),
          height10,
          Expanded(
            child: controller.isLoadingForCall.value &&
                    controller.callAstroListItems.isEmpty
                ? ListView.builder(
                    itemCount: 10,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    itemBuilder: (_, index) => const AstrologerCardSkeleton(),
                  )
                : controller.callAstroListItems.isEmpty
                    ? const Center(
                        child: NoDataWidget(
                          title: 'No astrologer found!',
                          subTitle: 'search again',
                          icon: Iconsax.box_remove,
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: _refreshAstrologers,
                        child: ListView.builder(
                          controller: _scrollController,
                          itemCount: controller.callAstroListItems.length + 2,
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          itemBuilder: (_, index) {
                            if (index == 0) {
                              return const Padding(
                                padding: EdgeInsets.only(top: 10.0, bottom: 10),
                                child: CustomCarousel(),
                              );
                            }

                            if (index ==
                                controller.callAstroListItems.length + 1) {
                              return controller.isLoadMoreForCall.value
                                  ? const Padding(
                                      padding: EdgeInsets.all(16.0),
                                      child: Center(
                                        child: CircularProgressIndicator(),
                                      ),
                                    )
                                  : const SizedBox.shrink();
                            }

                            return AstrologerCallCard(
                              astro: controller.callAstroListItems[index - 1],
                            );
                          },
                        ),
                      ),
          ),
        ],
      );
    });
  }
}
