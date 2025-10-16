import 'package:astroyoni/controller/astrologers/astrologer_controller.dart';
import 'package:astroyoni/controller/auth/signup_controller.dart';
import 'package:astroyoni/data/common/images/custom_image.dart';
import 'package:astroyoni/data/common/sized_box.dart';
import 'package:astroyoni/data/models/astrologer_model.dart';
import 'package:astroyoni/data/services/zego/audio/audio_call_controller.dart';
import 'package:astroyoni/views/astrologer/astro_details_screen.dart';
import 'package:astroyoni/views/chat/chat_message_screen.dart';
import 'package:astroyoni/views/intro_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/views/theme/app_theme.dart';

AuthController auth = Get.put(AuthController());
AudioCallController audioCallController = Get.put(AudioCallController());

class AstrologerCard extends StatelessWidget {
  final AstrologerModel astro;
  AstrologerCard({
    super.key,
    required this.astro,
  });
  AstrologerController controller = Get.put(AstrologerController());
  @override
  Widget build(BuildContext context) {
    final allServices =
        astro.serviceDetails?.expand((e) => e.servicePrices ?? []).toList() ??
            [];
    final availableService = allServices.firstWhere(
      (item) =>
          item.serviceType == 'chat' ||
          item.serviceType == 'call' ||
          item.serviceType == 'video',
      orElse: () => null,
    );
    return Obx(
      () => GestureDetector(
        onTap: () {
          Get.to(() => AstrologerDetailsScreen(
                id: astro.id.toString(),
              ));
        },
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: AppTheme.border2,width: 0.8),
            borderRadius: BorderRadius.circular(15),
          ),
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Stack(
                    children: [
                      Container(
                        width: 75,
                        height: 75,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          border: Border.all(color: AppTheme.border),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: CustomNetworkImage(
                            imageUrl: astro.profilePhotoUrl ??
                                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTav5BgNVwoIKdoQ0NvfDMbTj8snMHAcuNAUg&s',
                            radius: 10,
                          ),
                        ),
                        // Add astrologer image here if needed
                      ),
                      const Positioned(
                        bottom: 0,
                        right: 0,


                        child: CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 11,
                          child: Icon(Iconsax.verify5,
                              color: Color(0xff78C71A), size: 21),
                        ),
                        // child: Container(
                        //   width: 20,
                        //   height: 20,
                        //   decoration: BoxDecoration(
                        //     color: astro.availabilityStatus == 'online'
                        //         ? Colors.green.shade500
                        //         : Colors.red.shade500,
                        //     shape: BoxShape.circle,
                        //     border: Border.all(color: Colors.white, width: 2),
                        //   ),
                        // ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: CustomDynamicText(
                                maxLine: 1,
                                textKey: astro.name ?? '',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            // const SizedBox(width: 4),
                            // const Icon(Iconsax.verify5,
                            //     color: Colors.green, size: 16),
                          ],
                        ),
                        height5,

                        CustomText(
                          textKey:
                              // 'Exp - 2 •  ${GetStringUtils(astro.gender)?.capitalize ?? 'Male'}',
                              'Exp - ${astro.experienceYear ?? '0'} Years',
                          fontSize: 13,
                          color: AppTheme.astrologerExperienceColor,
                        ),
                        // CustomText(
                        //   fontSize: 14,
                        //   textKey:
                        //       GetStringUtils(astro.gender)?.capitalize ?? '',
                        //   color: Colors.grey,
                        // ),
                        height5,
                        CustomText(
                          fontSize: 13,
                          maxLine: 2,
                          textKey: (astro.languages ?? [])
                              .map((e) => e.language?.name?.trim())
                              .join(', '),
                          color: AppTheme.astrologerLanguageColor,
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      DecoratedBox(
                        decoration: const BoxDecoration(
                          //color: AppTheme.primaryColor,
                          borderRadius: BorderRadius.all(Radius.circular(5)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          child: CustomText(
                            textKey: '${astro.averageRating ?? '0'} ★',
                            color: AppTheme.primaryColor ,fontSize: 17,
                          ),
                        ),
                      ),
                     // height5,
                      CustomText(
                        textKey: '${astro.totalClient} clients',
                        color: AppTheme.astrologerLanguageColor,
                        fontSize: 12,
                      ),
                      height5,
                      //  CustomText(textKey: '${24* int.parse(astro.price.toString())} clients', fontSize: 12),
                      GestureDetector(
                        onTap: () {
                          controller.toggleFavorite(astro.id.toString());
                        },
                        child: Obx(() {
                          final favList = controller.favAstroList.value.data;
                          final isFav = favList != null &&
                              favList
                                  .any((item) => item.astrologerId == astro.id);
                          return Icon(
                            isFav ? Iconsax.heart5 : Iconsax.heart,
                            color: isFav
                                ? const Color.fromARGB(255, 227, 15, 15)
                                : AppTheme.astrologerFavIconColor,
                          );
                        }),
                      )
                    ],
                  )
                ]),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 5,
                  runSpacing: 5,
                  children: (astro.skills == null || astro.skills!.isEmpty)
                      ? [
                          _buildSkill('Vedic'),
                          _buildSkill('Nadi'),
                          _buildSkill('Face Reading'),
                        ]
                      : astro.skills!
                          .take(3) // ✅ Show only first 3
                          .map((skill) =>
                              _buildSkill(skill.astrologySkill!.name!.trim()))
                          .toList(),
                ),
                const SizedBox(height: 14),
                (controller.chatReqList.value.data == null)
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Iconsax.message,
                                size: 20,
                                color: AppTheme.astrologerLanguageColor,


                              ),
                              width5,
                              const CustomText(
                                textKey: 'Chat',
                                fontSize: 12,
                                color: AppTheme.astrologerLanguageColor,
                              ),
                              CustomText(
                                textKey:
                                    '₹ ${availableService?.price ?? '0'}/Min',
                                fontSize: 14,
                                color: AppTheme.astrologerLanguageColor,
                              ),

                              Text("check")
                            ],
                          ),
                          // ChatBtn(
                          //   onTapBtn: () {
                          //     if (auth.isNotLoggedIn()) {
                          //       Get.to(() => const IntroScreen());
                          //       return;
                          //     }
                          //
                          //     controller.addBooking(
                          //       astroId: astro.id.toString(),
                          //       servicePriceId: availableService?.id.toString(),
                          //       serviceType:
                          //           availableService?.serviceType ?? '',
                          //       astro: astro,
                          //     );
                          //   },
                          //   isOnline: astro.availabilityStatus == 'online',
                          //   icon:
                          //       availableService?.availabilityStatus == 'online'
                          //           ? Iconsax.message5
                          //           : Iconsax.message_remove5,
                          //   name: availableService?.serviceType ?? 'Service',
                          //   bgColor:
                          //       availableService?.availabilityStatus == 'online'
                          //           ? Colors.green
                          //           : Colors.red,
                          // ),
                        ],
                      )
                    : (availableService?.availabilityStatus == 'offline' ||
                            astro.availabilityStatus == 'offline')
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(children: [
                                const Icon(
                                  Iconsax.message,
                                  size: 20,

                                ),
                                width5,
                                CustomText(
                                  textKey: availableService?.serviceType ??
                                      'Service',
                                  fontSize: 12,
                                ),
                                CustomText(
                                  textKey:
                                      '₹ ${availableService?.price ?? '0'}/Min',
                                  fontSize: 14,
                                ),
                              ]),
                              ChatBtn(
                                onTapBtn: () {},
                                isOnline: astro.availabilityStatus == 'online',
                                icon: Iconsax.forbidden,
                                name: "Chat",
                                bgColor: Colors.red,
                              ),
                            ],
                          )
                        : controller.chatReqList.value.data!
                                .any((item) => item.astrologerId == astro.id)
                            ? Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(children: [
                                    const Icon(
                                      Iconsax.message,
                                      size: 20,
                                    ),
                                    width5,
                                    CustomText(
                                      textKey: availableService?.serviceType ??
                                          'Service',
                                      fontSize: 12,
                                    ),
                                    CustomText(
                                      textKey:
                                          '₹ ${availableService?.price ?? '0'}/Min',
                                      fontSize: 14,
                                    ),
                                  ]),
                                  ChatBtn(
                                    onTapBtn: () {},
                                    isOnline:
                                        astro.availabilityStatus == 'online',
                                    icon: Iconsax.tick_circle4,
                                    name: 'Requested',
                                  ),
                                ],
                              )
                            : controller.chatReqList.value.data!.any(
                                    (item) => item.astrologerId == astro.id)
                                ? Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(children: [
                                        const Icon(
                                          Iconsax.message,
                                          size: 20,
                                        ),
                                        width5,
                                        CustomText(
                                          textKey:
                                              availableService?.serviceType ??
                                                  'Service',
                                          fontSize: 12,
                                        ),
                                        CustomText(
                                          textKey:
                                              '₹ ${availableService?.price ?? '0'}/Min',
                                          fontSize: 14,
                                        ),
                                      ]),
                                      ChatBtn(
                                        onTapBtn: () {},
                                        isOnline: astro.availabilityStatus ==
                                            'online',
                                        icon: Iconsax.tick_circle4,
                                        name: 'Requested',
                                      ),
                                    ],
                                  )
                                : (controller.ongoingChatList.value.data !=
                                            null &&
                                        controller.ongoingChatList.value.data!
                                            .any((item) =>
                                                item.astrologerId == astro.id))
                                    ? Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              const Icon(
                                                Iconsax.message,
                                                size: 20,
                                              ),
                                              width5,
                                              CustomText(
                                                textKey: availableService
                                                        ?.serviceType ??
                                                    'Service',
                                                fontSize: 12,
                                              ),
                                              CustomText(
                                                textKey:
                                                    '₹ ${availableService?.price ?? '0'}/Min',
                                                fontSize: 14,
                                              ),
                                            ],
                                          ),
                                          ChatBtn(
                                            bgColor: Colors.blue,
                                            onTapBtn: () {
                                              final booking = controller
                                                  .ongoingChatList.value.data!
                                                  .firstWhere((item) =>
                                                      item.astrologerId ==
                                                      astro.id);

                                              Get.to(() => ChatMessageScreen(
                                                    status:
                                                        booking.status ?? '',
                                                    bookingId:
                                                        booking.id.toString(),
                                                    recieverId: booking
                                                            .astrologer?.userId
                                                            .toString() ??
                                                        '',
                                                    bookingStartDate:
                                                        booking.bookingDate ??
                                                            '',
                                                    bookingStartTime:
                                                        booking.startTime ?? '',
                                                  ));
                                            },
                                            isOnline:
                                                astro.availabilityStatus ==
                                                    'online',
                                            icon: Iconsax.tick_circle4,
                                            name: 'Go to Chat',
                                          ),
                                        ],
                                      )
                                    : Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(children: [
                                            const Icon(
                                              Iconsax.message,
                                              size: 20,
                                            ),
                                            width5,
                                            CustomText(
                                              textKey:
                                                  "${availableService?.serviceType ?? 'Service'} ",
                                              fontSize: 12,
                                            ),
                                            CustomText(
                                              textKey:
                                                  '₹ ${availableService?.price ?? '0'}/Min',
                                              fontSize: 14,
                                            ),
                                          ]),
                                          ChatBtn(
                                            onTapBtn: () {
                                              if (auth.isNotLoggedIn()) {
                                                Get.to(
                                                    () => const IntroScreen());
                                                return;
                                              }

                                              controller.addBooking(
                                                astroId: astro.id.toString(),
                                                servicePriceId: availableService
                                                    ?.id
                                                    .toString(),
                                                serviceType: availableService
                                                        ?.serviceType ??
                                                    '',
                                                astro: astro,
                                              );
                                            },
                                            isOnline:
                                                astro.availabilityStatus ==
                                                    'online',
                                            icon: availableService
                                                        ?.availabilityStatus ==
                                                    'online'
                                                ? Iconsax.message5
                                                : Iconsax.message_remove5,
                                            name:
                                                availableService?.serviceType ??
                                                    'Service',
                                            bgColor: availableService
                                                        ?.availabilityStatus ==
                                                    'online'
                                                ? Colors.green
                                                : Colors.red,
                                          ),
                                        ],
                                      )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// extension StringExtension on String {
//   String get capitalizeFirst =>
//       isNotEmpty ? '${this[0].toUpperCase()}${substring(1)}' : this;
// }

class AstrologerCallCard extends StatelessWidget {
  final AstrologerModel astro;
  AstrologerCallCard({
    super.key,
    required this.astro,
  });
  AstrologerController controller = Get.put(AstrologerController());
  AudioCallController audioCallController = Get.put(AudioCallController());
  @override
  Widget build(BuildContext context) {
    // if(astro.serviceDetails?.first.servicePrices != null && astro.serviceDetails!.first.servicePrices!.isNotEmpty)
    final callService = astro.serviceDetails?.first.servicePrices?.firstWhere(
      (item) => item.serviceType == 'call',
    );

    return Obx(
      () => GestureDetector(
        onTap: () {
          Get.to(AstrologerDetailsScreen(
            id: astro.id.toString(),
          ));
        },
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: AppTheme.border2,width: 0.8),
            borderRadius: BorderRadius.circular(15),
          ),
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Stack(
                    children: [
                      Container(
                        width: 75,
                        height: 75,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          border: Border.all(color: AppTheme.border),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: CustomNetworkImage(
                            imageUrl: astro.profilePhotoUrl ??
                                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTav5BgNVwoIKdoQ0NvfDMbTj8snMHAcuNAUg&s',
                            radius: 10,
                          ),
                        ),
                        // Add astrologer image here if needed
                      ),
                      const Positioned(
                        bottom: 0,
                        right: 0,

                        child:  CircleAvatar(
                          backgroundColor: Colors.white,
                          radius:11 ,
                          child: Icon(Iconsax.verify5,
                              color: Color(0xff78C71A), size: 21),
                        ),
                        // child: Container(
                        //   width: 20,
                        //   height: 20,
                        //   decoration: BoxDecoration(
                        //     color: astro.availabilityStatus == 'online'
                        //         ? Colors.green.shade500
                        //         : Colors.red.shade500,
                        //     shape: BoxShape.circle,
                        //     border: Border.all(color: Colors.white, width: 2),
                        //   ),
                        // ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: CustomDynamicText(
                                maxLine: 1,
                                textKey: astro.name ?? '',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            // const SizedBox(width: 4),
                            // const Icon(Iconsax.verify5,
                            //     color: Colors.green, size: 16),
                          ],
                        ),
                        height5,
                        CustomText(
                          fontSize: 13,
                          textKey: 'Exp - ${astro.experienceYear ?? '0'} Years',
                          color: AppTheme.astrologerExperienceColor,
                          //color: Colors.grey,

                        ),
                        height5,
                        // CustomText(
                        //   textKey:
                        //       GetStringUtils(astro.gender)?.capitalize ?? '',
                        //   color: Colors.grey,
                        //   fontSize: 14,
                        // ),
                        CustomText(
                          fontSize: 13,
                          maxLine: 2,
                          textKey: (astro.languages ?? [])
                              .map((e) => e.language?.name?.trim())
                              .join(', '),
                          color: AppTheme.astrologerLanguageColor,
                          //color: Colors.grey,
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      DecoratedBox(
                        decoration: const BoxDecoration(
                          //color: AppTheme.primaryColor,
                          borderRadius: BorderRadius.all(Radius.circular(5)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          child: CustomText(
                            textKey: '${astro.averageRating ?? '0'} ★',
                            color: AppTheme.primaryColor,fontSize: 17,
                          ),
                        ),
                      ),
                   //   height1,
                      CustomText(
                        textKey: '${astro.totalClient} clients',
                        color: AppTheme.astrologerLanguageColor,
                        fontSize: 12,
                      ),
                      height5,
                      GestureDetector(
                        onTap: () {
                          controller.toggleFavorite(astro.id.toString());
                        },
                        child: Obx(() {
                          final favList = controller.favAstroList.value.data;
                          final isFav = favList != null &&
                              favList
                                  .any((item) => item.astrologerId == astro.id);
                          return Icon(
                            isFav ? Iconsax.heart5 : Iconsax.heart,
                            color: isFav
                                ? const Color.fromARGB(255, 227, 15, 15)
                                : AppTheme.astrologerFavIconColor,
                          );
                        }),
                      )
                    ],
                  )
                ]),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 5,
                  runSpacing: 5,
                  children: (astro.skills == null || astro.skills!.isEmpty)
                      ? [
                          _buildSkill('Vedic'),
                          _buildSkill('Nadi'),
                          _buildSkill('Face Reading'),
                        ]
                      : astro.skills!
                          .take(3) // ✅ Show only first 3
                          .map((skill) =>
                              _buildSkill(skill.astrologySkill!.name!.trim()))
                          .toList(),
                ),
                const SizedBox(height: 14),
                // controller.chatReqList.value.data!
                //         .any((item) => item.astrologerId == astro.id)
                //     ? Row(
                //         mainAxisAlignment: MainAxisAlignment.end,
                //         children: [
                //           ChatBtn(
                //               onTapBtn: () {},
                //               isOnline: isOnline,
                //               icon: Iconsax.tick_circle4,
                //               name: 'Requested'),
                //           width20,
                //           ChatBtn(
                //             onTapBtn: () {
                //               controller.cancelChatRq(astro.id.toString());
                //             },
                //             isOnline: isOnline,
                //             icon: Iconsax.close_circle,
                //             name: 'Cancel',
                //             bgColor: Colors.red,
                //           ),
                //         ],
                //       )
                //     :
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Iconsax.call,
                          size: 20,
                          color: AppTheme.astrologerLanguageColor,
                        ),
                        width5,
                        const CustomText(
                          textKey: 'Audio ',
                          fontSize: 12,
                          color: AppTheme.astrologerLanguageColor,
                        ),
                        CustomText(
                          textKey: '₹ ${callService?.price ?? '0'}/Min',
                          fontSize: 14,
                          color: AppTheme.astrologerLanguageColor,
                        ),
                      ],
                    ),
                    (controller.callReqList.value.data == null)
                        ? ChatBtn(
                            onTapBtn: () {
                              if (auth.isNotLoggedIn()) {
                                Get.to(() => const IntroScreen());
                                return;
                              }
                              audioCallController.initZego();
                              controller.addBooking(
                                  astroId: astro.id.toString(),
                                  servicePriceId: callService?.id.toString(),
                                  serviceType: "call",
                                  astro: astro);
                            },
                            isOnline: astro.availabilityStatus == 'online',
                            icon: astro.availabilityStatus == 'online'
                                ? Iconsax.call
                                : Iconsax.call_remove,
                            name: 'Call',
                            bgColor: astro.availabilityStatus == 'online'
                                ? Colors.green
                                : Colors.red,
                          )
                        : (astro.availabilityStatus == 'offline' ||
                                astro.availabilityStatus == 'offline')
                            ? Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  ChatBtn(
                                    onTapBtn: () {},
                                    isOnline: false,
                                    icon: Iconsax.forbidden,
                                    name: "Call",
                                    bgColor: Colors.red,
                                  ),
                                ],
                              )
                            : controller.callReqList.value.data!.any(
                                    (item) => item.astrologerId == astro.id)
                                ? Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      ChatBtn(
                                        onTapBtn: () {},
                                        isOnline: astro.availabilityStatus ==
                                            'online',
                                        icon: Iconsax.tick_circle4,
                                        name: 'Requested',
                                      ),
                                      // Optional Cancel Button
                                      // ChatBtn(
                                      //   onTapBtn: () {
                                      //     controller.cancelChatRq(astro.id.toString());
                                      //   },
                                      //   isOnline: isOnline,
                                      //   icon: Iconsax.close_circle,
                                      //   name: 'Cancel',
                                      //   bgColor: Colors.red,
                                      // ),
                                    ],
                                  )
                                : (astro.availabilityStatus == 'offline' ||
                                        callService?.availabilityStatus ==
                                            'offline')
                                    ? Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          ChatBtn(
                                            onTapBtn: () {},
                                            isOnline:
                                                astro.availabilityStatus ==
                                                    'online',
                                            icon: Iconsax.forbidden,
                                            name: "call",
                                            bgColor: Colors.red,
                                          ),
                                        ],
                                      )
                                    : ChatBtn(
                                        onTapBtn: () {
                                          if (auth.isNotLoggedIn()) {
                                            Get.to(() => const IntroScreen());
                                            return;
                                          }
                                          controller.addBooking(
                                              astroId: astro.id.toString(),
                                              servicePriceId:
                                                  callService?.id.toString(),
                                              serviceType: "call",
                                              astro: astro);
                                        },
                                        isOnline:
                                            callService?.availabilityStatus ==
                                                'online',
                                        icon: callService?.availabilityStatus ==
                                                'online'
                                            ? Iconsax.call
                                            : Iconsax.call_remove,
                                        name: 'Call',
                                        bgColor:
                                            callService?.availabilityStatus ==
                                                    'online'
                                                ? Colors.green
                                                : Colors.red,
                                      )
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AstrologerVideoCard extends StatelessWidget {
  final AstrologerModel astro;
  AstrologerVideoCard({
    super.key,
    required this.astro,
  });
  AstrologerController controller = Get.put(AstrologerController());
  @override
  Widget build(BuildContext context) {
    final callService = astro.serviceDetails?.first.servicePrices?.firstWhere(
      (item) => item.serviceType == 'video',
    );
    return Obx(
      () => GestureDetector(
        onTap: () {
          Get.to(AstrologerDetailsScreen(
            id: astro.id.toString(),
          ));
        },
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: AppTheme.border2,width: 0.8),
            borderRadius: BorderRadius.circular(15),
          ),
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Stack(
                    children: [
                      Container(
                        width: 75,
                        height: 75,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          border: Border.all(color: AppTheme.border),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(2.0),
                          child: CustomNetworkImage(
                            imageUrl: astro.profilePhotoUrl ??
                                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTav5BgNVwoIKdoQ0NvfDMbTj8snMHAcuNAUg&s',
                            radius: 10,
                          ),
                        ),
                        // Add astrologer image here if needed
                      ),
                      const Positioned(
                        bottom: 0,
                        right: 0,
                        child: CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 11,
                          child: Icon(Iconsax.verify5,
                              color: Color(0xff78C71A), size: 21),
                        ),
                        // Container(
                        //
                        //   width: 20,
                        //   height: 20,
                        //   decoration: BoxDecoration(
                        //     color: astro.availabilityStatus == 'online'
                        //         ? Colors.green.shade500
                        //         : Colors.red.shade500,
                        //     shape: BoxShape.circle,
                        //     border: Border.all(color: Colors.white, width: 2),
                        //   ),
                        // ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: CustomDynamicText(
                                maxLine: 1,
                                textKey: astro.name ?? '',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(width: 4),
                            // const Icon(Iconsax.verify5,
                            //     color: Colors.green, size: 16),
                          ],
                        ),
                        height5,
                        CustomText(
                          textKey: 'Exp - ${astro.experienceYear ?? '0'} Years',
                          color: AppTheme.astrologerExperienceColor,
                          fontSize: 13,
                        ),
                        // CustomText(
                        //   textKey:
                        //       GetStringUtils(astro.gender)?.capitalize ?? '',
                        //   color: Colors.grey,
                        //   fontSize: 14,
                        // ),
                        height5,
                        CustomText(
                          fontSize: 13,
                          maxLine: 2,
                          textKey: (astro.languages ?? [])
                              .map((e) => e.language?.name?.trim())
                              .join(', '),
                          color: AppTheme.astrologerLanguageColor,
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      DecoratedBox(
                        decoration: const BoxDecoration(
                         // color: AppTheme.primaryColor,
                          borderRadius: BorderRadius.all(Radius.circular(5)),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          child: CustomText(
                            textKey: '${astro.averageRating ?? '0'} ★',
                            color: AppTheme.primaryColor,
                            fontSize: 17,
                          ),
                        ),
                      ),
                      // const SizedBox(height: 6),
                      // height5,
                      CustomText(
                        textKey: '${astro.totalClient} clients',
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                      height5,
                      GestureDetector(
                        onTap: () {
                          controller.toggleFavorite(astro.id.toString());
                        },
                        child: Obx(() {
                          final favList = controller.favAstroList.value.data;
                          final isFav = favList != null &&
                              favList
                                  .any((item) => item.astrologerId == astro.id);
                          return Icon(
                            isFav ? Iconsax.heart5 : Iconsax.heart,
                            color: isFav
                                ? const Color.fromARGB(255, 227, 15, 15)
                                : AppTheme.astrologerFavIconColor,
                          );
                        }),
                      )
                    ],
                  )
                ]),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 5,
                  runSpacing: 5,
                  children: (astro.skills == null || astro.skills!.isEmpty)
                      ? [
                          _buildSkill('Vedic'),
                          _buildSkill('Nadi'),
                          _buildSkill('Face Reading'),
                        ]
                      : astro.skills!
                          .take(3) // ✅ Show only first 3
                          .map((skill) =>
                              _buildSkill(skill.astrologySkill!.name!.trim()))
                          .toList(),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Iconsax.video,
                          size: 20,
                          color: AppTheme.astrologerLanguageColor,
                        ),
                        width5,
                        const CustomText(
                          textKey: 'Video ',
                          fontSize: 12,
                          color: AppTheme.astrologerLanguageColor,
                        ),
                        CustomText(
                          textKey: '₹ ${callService?.price ?? '0'}/Min',
                          fontSize: 14,
                          color: AppTheme.astrologerLanguageColor,
                        ),
                      ],
                    ),
                    (controller.videoCallReqList.value.data == null)
                        ? ChatBtn(
                            onTapBtn: () {
                              if (auth.isNotLoggedIn()) {
                                Get.to(() => const IntroScreen());
                                return;
                              }
                              audioCallController.initZego();
                              controller.addBooking(
                                  astroId: astro.id.toString(),
                                  servicePriceId: callService?.id.toString(),
                                  serviceType: "video",
                                  astro: astro);
                            },
                            isOnline:
                                callService?.availabilityStatus == 'online',
                            icon: callService?.availabilityStatus == 'online'
                                ? Iconsax.video
                                : Iconsax.video_remove,
                            name: 'Video',
                            bgColor: callService?.availabilityStatus == 'online'
                                ? Colors.green
                                : Colors.red,
                          )
                        : controller.videoCallReqList.value.data!
                                .any((item) => item.astrologerId == astro.id)
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  ChatBtn(
                                    onTapBtn: () {},
                                    isOnline:
                                        astro.availabilityStatus == 'online',
                                    icon: Iconsax.tick_circle4,
                                    name: 'Requested',
                                  ),
                                  // Optional cancel button
                                  // ChatBtn(
                                  //   onTapBtn: () {
                                  //     controller.cancelChatRq(astro.id.toString());
                                  //   },
                                  //   isOnline: isOnline,
                                  //   icon: Iconsax.close_circle,
                                  //   name: 'Cancel',
                                  //   bgColor: Colors.red,
                                  // ),
                                ],
                              )
                            : (astro.availabilityStatus == 'offline' ||
                                    callService?.availabilityStatus ==
                                        'offline')
                                ? Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      ChatBtn(
                                        onTapBtn: () {},
                                        isOnline: astro.availabilityStatus ==
                                            'online',
                                        icon: Iconsax.forbidden,
                                        name: "video",
                                        bgColor: Colors.red,
                                      ),
                                    ],
                                  )
                                : ChatBtn(
                                    onTapBtn: () {
                                      if (auth.isNotLoggedIn()) {
                                        Get.to(() => const IntroScreen());
                                        return;
                                      }
                                      controller.addBooking(
                                          astroId: astro.id.toString(),
                                          servicePriceId:
                                              callService?.id.toString(),
                                          serviceType: "video",
                                          astro: astro);
                                    },
                                    isOnline:
                                        astro.availabilityStatus == 'online',
                                    icon: astro.availabilityStatus == 'online'
                                        ? Iconsax.video
                                        : Iconsax.video_remove,
                                    name: 'Video',
                                    bgColor:
                                        astro.availabilityStatus == 'online'
                                            ? Colors.green
                                            : Colors.red,
                                  )
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget _buildSkill(String text) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 5.0, vertical: 5),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: AppTheme.primaryColor),
    ),
    child:
        CustomText(textKey: text, fontSize: 11, color: AppTheme.astrologerExpertiesColor),
  );
}

// Optional: Add this extension for capitalizing call type
extension StringCapitalize on String {
  String capitalize() =>
      isEmpty ? '' : '${this[0].toUpperCase()}${substring(1)}';
}

class ChatBtn extends StatelessWidget {
  final VoidCallback? onTapBtn;
  final bool isOnline;
  final IconData icon;
  final Color bgColor;
  final String name;

  const ChatBtn(
      {super.key,
      required this.onTapBtn,
      required this.isOnline,
      required this.icon,
      this.bgColor = Colors.green,
      required this.name});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTapBtn,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // Row(
          //   children: [
          //     Icon(icon, size: 18),
          //     const SizedBox(width: 6),
          //     CustomText(textKey: name),
          //   ],
          // ),
          DecoratedBox(
            decoration: BoxDecoration(
              border: Border.all(
                color: bgColor,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  Icon(
                    icon,
                    size: 18,
                    color: bgColor,
                  ),
                  const SizedBox(width: 6),
                  CustomText(
                    textKey: name,
                    color: bgColor,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AstrologerRequestedCard extends StatelessWidget {
  final AstrologerModel astro;
  final VoidCallback? onTap;
  final String? serviceType;
  AstrologerRequestedCard({
    super.key,
    required this.serviceType,
    required this.astro,
    this.onTap,
  });
  AstrologerController controller = Get.put(AstrologerController());
  @override
  Widget build(BuildContext context) {
    // final chatService = astro.serviceDetails?.first.servicePrices?.firstWhere(
    //   (item) => item.serviceType == serviceType,
    // );
    return GestureDetector(
      onTap: () {
        Get.to(() => AstrologerDetailsScreen(
              id: astro.id.toString(),
            ));
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: AppTheme.border),
          borderRadius: BorderRadius.circular(15),
        ),
        margin: const EdgeInsets.symmetric(vertical: 8),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Stack(
                  children: [
                    Container(
                      width: 75,
                      height: 75,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        border: Border.all(color: AppTheme.border),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: CustomNetworkImage(
                          imageUrl: astro.profilePhotoUrl ??
                              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTav5BgNVwoIKdoQ0NvfDMbTj8snMHAcuNAUg&s',
                          radius: 10,
                        ),
                      ),
                      // Add astrologer image here if needed
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: astro.availabilityStatus == 'online'
                              ? Colors.green.shade500
                              : Colors.red.shade500,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: CustomDynamicText(
                              maxLine: 1,
                              textKey: astro.name ?? '',
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(Iconsax.verify5,
                              color: Colors.green, size: 16),
                        ],
                      ),
                      CustomText(
                        textKey: 'Exp - ${astro.experienceYear ?? '0'} Years',
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                      CustomText(
                        textKey: GetStringUtils(astro.gender)?.capitalize ?? '',
                        color: Colors.grey,
                        fontSize: 14,
                      ),
                      CustomText(
                        fontSize: 14,
                        maxLine: 2,
                        textKey: (astro.languages ?? [])
                            .map((e) => e.language?.name?.trim())
                            .join(', '),
                        color: Colors.grey,
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    DecoratedBox(
                      decoration: const BoxDecoration(
                        color: AppTheme.primaryColor,
                        borderRadius: BorderRadius.all(Radius.circular(5)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        child: CustomText(
                          textKey: '${astro.averageRating ?? '0'} ★',
                          color: Colors.white,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    height5,
                    CustomText(
                      textKey: '${astro.totalClient} clients',
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                    height5,
                    GestureDetector(
                      onTap: () {
                        controller.toggleFavorite(astro.id.toString());
                      },
                      child: Obx(() {
                        final favList = controller.favAstroList.value.data;
                        final isFav = favList != null &&
                            favList
                                .any((item) => item.astrologerId == astro.id);
                        return Icon(
                          isFav ? Iconsax.heart5 : Iconsax.heart,
                          color: isFav
                              ? const Color.fromARGB(255, 227, 15, 15)
                              : null,
                        );
                      }),
                    )
                  ],
                )
              ]),
              const SizedBox(height: 12),
              Wrap(
                spacing: 5,
                runSpacing: 5,
                children: (astro.skills == null || astro.skills!.isEmpty)
                    ? [
                        _buildSkill('Vedic'),
                        _buildSkill('Nadi'),
                        _buildSkill('Face Reading'),
                      ]
                    : astro.skills!
                        .take(3) // ✅ Show only first 3
                        .map((skill) =>
                            _buildSkill(skill.astrologySkill!.name!.trim()))
                        .toList(),
              ),
              const SizedBox(height: 12),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(children: [
                    // const Icon(
                    //   Iconsax.message,
                    //   size: 20,
                    // ),
                    // width5,
                    // CustomText(
                    //   textKey: GetStringUtils(serviceType)?.capitalize ?? '',
                    //   fontSize: 12,
                    // ),
                    // CustomText(
                    //   textKey: '₹ ${chatService?.price ?? '0'}/Min',
                    //   fontSize: 14,
                    // ),
                  ]),
                  ChatBtn(
                    onTapBtn: onTap,
                    isOnline: true,
                    icon: Iconsax.close_circle,
                    name: 'Cancel',
                    bgColor: Colors.red,
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
