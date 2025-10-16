import 'package:astroyoni/controller/astrologers/astrologer_controller.dart';
import 'package:astroyoni/controller/auth/signup_controller.dart';
import 'package:astroyoni/data/common/app_bar/additional_app_bar.dart';
import 'package:astroyoni/data/common/images/custom_image.dart';
import 'package:astroyoni/data/models/astrologer_model.dart';
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/data/common/sized_box.dart';
import 'package:astroyoni/utils/utils.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:photo_viewer/photo_viewer.dart';

class AstrologerDetailsScreen extends StatelessWidget {
  final String id;

  AstrologerDetailsScreen({super.key, required this.id}) {
    Future.microtask(() => controller.getAstrologerById(id));
  }

  final AuthController auth = Get.put(AuthController());
  final AstrologerController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AdditionalAppBar(
          title: 'Profile',
          action: [
            Obx(() {
              final astro = controller.singleAstro.value.data;
              final favList = controller.favAstroList.value.data;
              final isFav = astro != null &&
                  favList != null &&
                  favList.any((item) => item.astrologerId == astro.id);

              return GestureDetector(
                onTap: () {
                  if (auth.isNotLoggedIn() || astro == null) return;
                  controller.toggleFavorite(astro.id.toString());
                },
                child: Icon(
                  isFav ? Iconsax.heart5 : Iconsax.heart,
                  color: isFav ? const Color.fromARGB(255, 227, 15, 15) : null,
                ),
              );
            }),
            width10,
          ],
        ),
        bottomNavigationBar: Obx(() {
          final astro = controller.singleAstro.value.data;
          if (astro == null) return const SizedBox();
          return _buildBottomBar(astro);
        }),
        body: Obx(() {
          if (controller.isLoadingSingle.value) {
            return const Center(
                child: CircularProgressIndicator(
              color: AppTheme.primaryColor,
            ));
          } else if (controller.singleAstro.value.data == null) {
            return const Center(child: Text("No Data Found"));
          }

          final astro = controller.singleAstro.value.data!;
          return Column(
            children: [
              Expanded(
                child: Column(
                  children: [
                    _buildHeader(astro),
                    const TabBar(
                      labelColor: AppTheme.astrologerExpertiesColor,
                      unselectedLabelColor: Color(0xff697C8C),
                      indicatorColor: AppTheme.astrologerExpertiesColor,
                      indicatorSize: TabBarIndicatorSize.tab,
                      tabs: [Tab(text: "About"), Tab(text: "Reviews")],
                    ),
                    Expanded(
                      child: TabBarView(
                        children: [
                          /// ABOUT TAB
                          SingleChildScrollView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsets.all(16),
                            child: _buildAboutTab(astro),
                          ),

                          /// REVIEWS TAB
                          SingleChildScrollView(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: const EdgeInsets.all(16),
                            child: _buildReviewsTab(astro),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildHeader(AstrologerModel astro) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          CustomImage(
            imageUrl: astro.profilePhotoUrl ?? '',
            isNetwork: true,
            width: 100,
            height: 100,
            radius: 50,
          ),
          height10,
          CustomDynamicText(
            textKey: astro.name ?? '',
            fontWeight: FontWeight.w500,
            fontSize: 16,
          ),
          height20,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildStatColumn("${astro.experienceYear ?? '0'} Years", "Experience"),
                Container(height: 40, width: 0.5, color: Colors.grey.shade300),
                Column(
                  children: [
                    const CustomText(
                        textKey: "Ratings",
                        fontSize: 14,
                        color: AppTheme.astrologerExColor,fontWeight: FontWeight.w500,),
                    SizedBox(height: 5,),
                    Row(
                      children: [
                        CustomText(
                          textKey: astro.averageRating.toString(),
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: AppTheme.astrologerExpertiesColor,
                        ),
                        width5,
                        const Icon(Icons.star, size: 14, color:AppTheme.astrologerExpertiesColor, ),
                      ],
                    ),

                  ],
                ),
                Container(height: 40, width: 0.5, color: Colors.grey.shade300),
                _buildStatColumn(astro.totalClient.toString(), "Clients"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutTab(AstrologerModel astro) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomReadMoreText(
          showReadMore: true,
          textKey: astro.serviceDetails?.first.description ?? '',
          fontSize: 14,
          maxLine: 10,
          color: Color(0xff1F1F1F),
        ),
        height20,
        if (astro.serviceDetails?[0].photos != null &&
            astro.serviceDetails![0].photos!.isNotEmpty)
          SizedBox(
            height: 150,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: astro.serviceDetails?[0].photos?.length ?? 0,
              itemBuilder: (_, index) => Container(
                height: 150,
                width: 150,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: PhotoViewerImage(
                      imageUrl:
                          astro.serviceDetails![0].photos![index].file ?? '',
                    ),
                  ),
                ),
              ),
              separatorBuilder: (_, __) => width10,
            ),
          ),
        height20,
        const CustomText(textKey: "Skills", fontWeight: FontWeight.w500),
        height10,
        Wrap(
          spacing: 5,
          runSpacing: 5,
          children: (astro.skills ?? [])
              .map((skill) => _chip(skill.astrologySkill!.name!.trim()))
              .toList(),
        ),
        if (astro.languages != null && astro.languages!.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 10.0, top: 20),
            child: const CustomText(
              textKey: "Languages",
              fontWeight: FontWeight.w500,
            ),
          ),
        Wrap(
          spacing: 8,
          children: (astro.languages ?? [])
              .map((lang) => lang.language?.name?.capitalizeFirst ?? '')
              .where((lang) => lang.isNotEmpty)
              .map((lang) => _chip(lang))
              .toList(),
        ),
        height20,
        const CustomText(textKey: "Expertise", fontWeight: FontWeight.w500),
        height10,
        Wrap(
          spacing: 8,
          children: (astro.serviceDetails?[0].expertise ?? [])
              .map((exp) => exp.expertise?.name ?? '')
              .where((exp) => exp.isNotEmpty)
              .map((exp) => _chip(exp))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildReviewsTab(AstrologerModel astro) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Column(
              children: [
                CustomText(
                  textKey: astro.averageRating.toString(),
                  fontSize: 40,
                  fontWeight: FontWeight.w400,
                  color: AppTheme.astrologerExColor,
                ),
                CustomText(
                  textKey: "${astro.reviews?.length ?? 0} Reviews",
                  fontSize: 13,
                  color: AppTheme.astrologerExColor,
                ),
              ],
            ),
            width40,
            Expanded(
              child: Column(
                children: List.generate(5, (index) {
                  int stars = 5 - index;
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        CustomText(textKey: "$stars ",color: AppTheme.astrologerExColor,),
                        const Expanded(
                          child: Icon(Icons.star,
                              size: 18,
                              color: Color(0xffF7B124)),
                        ),
                        width5,
                        Expanded(
                          flex: 5,
                          child: LinearProgressIndicator(
                            value: (5 - index) / 5,
                            color: AppTheme.astrologerExpertiesColor,
                            backgroundColor: Color(0xffE4E8EB),
                          ),
                        )
                      ],
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
        height20,
        const CustomText(textKey: "User Reviews", fontWeight: FontWeight.bold),
        height10,
        if (astro.reviews != null && astro.reviews!.isNotEmpty)
          Column(
            children: astro.reviews!.map((review) {
              return Card(
                color: Colors.white,
                margin: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: Colors.grey.shade200, width: 1),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: CustomImage(
                              imageUrl:
                                  review.client?.profilePhotoUrl ?? '',
                              isNetwork: true,
                              height: 40,
                              width: 40,
                            ),
                          ),
                          width10,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                  textKey: review.client?.name ?? 'Anonymous',
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                  color: AppTheme.astrologerExColor,
                                ),
                                CustomText(
                                  textKey: Utils.getDateTimeInFormOfDDMMYY(dateTimeValue: review.createdAt) ?? '',
                                  fontSize: 11,
                                  color: Colors.grey.shade500,
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.amber.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.star,
                                    color: Colors.amber, size: 16),
                                width5,
                                CustomText(
                                  textKey: "${review.ratting ?? 0}",
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: Colors.amber.shade800,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      height10,
                      CustomReadMoreText(
                        showReadMore: true,
                        fontSize: 13,
                        maxLine: 3,
                        textKey: review.review ?? '',
                        color: Colors.grey.shade800,
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          )
        else
          const Text("No Reviews"),
      ],
    );
  }

  Widget _buildBottomBar(AstrologerModel astro) {
    final allServices =
        astro.serviceDetails?.expand((e) => e.servicePrices ?? []).toList() ??
            [];

    final hasAudio = allServices.any((item) => item.serviceType == 'call');
    final hasVideo = allServices.any((item) => item.serviceType == 'video');
    final hasChat = allServices.any((item) => item.serviceType == 'chat');

    String? _getServicePriceId(String type) {
      try {
        return allServices
            .firstWhere((item) => item.serviceType == type)
            .id
            ?.toString();
      } catch (_) {
        return null;
      }
    }

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey.shade300)),
        color: Colors.white,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (hasAudio)
            CustomBgButton(
              icon: Icons.call,
              label: "Audio",
              onTap: () {
                controller.addBooking(
                  astroId: astro.id.toString(),
                  servicePriceId: _getServicePriceId('call'),
                  serviceType: "call",
                  astro: astro,
                );
              },
            ),
          if (hasVideo)
            CustomBgButton(
              icon: Icons.videocam,
              //Iconsax.video,

              label: "Video",
              onTap: () {
                controller.addBooking(
                  astroId: astro.id.toString(),
                  servicePriceId: _getServicePriceId('video'),
                  serviceType: "video",
                  astro: astro,
                );
              },
            ),
          if (hasChat)
            CustomBgButton(
              icon: Iconsax.message5,
              label: "Chat",
              onTap: () {
                controller.addBooking(
                  astroId: astro.id.toString(),
                  servicePriceId: _getServicePriceId('chat'),
                  serviceType: "chat",
                  astro: astro,
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String value, String label) {
    return Column(
      children: [

        if (label.isNotEmpty) height5,
        if (label.isNotEmpty)
          CustomText(textKey: label, fontSize: 14, color: AppTheme.astrologerExColor,fontWeight: FontWeight.w500,),
        SizedBox(height: 5,),
        CustomText(textKey: value, fontWeight:FontWeight.w600,color: AppTheme.astrologerExpertiesColor,),
      ],
    );
  }

  Widget _chip(String text) {
    return Chip(
      label: CustomText(textKey: text, fontSize: 12),
      backgroundColor: Colors.orange.shade50,
      side: BorderSide.none,
    );
  }
}

class CustomBgButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const CustomBgButton(
      {super.key, required this.icon, required this.label, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
        decoration: BoxDecoration(
          border: Border.all(color: Color(0xff05C760)),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(icon, color: Color(0xff05C760)),
            width5,
            CustomText(
              textKey: label,
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Color(0xff05C760),
            ),
          ],
        ),
      ),
    );
  }
}
