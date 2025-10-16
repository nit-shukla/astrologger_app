import 'dart:async';

import 'package:astroyoni/controller/auth/signup_controller.dart';
import 'package:astroyoni/data/common/app_bar/additional_app_bar.dart';
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/data/common/images/custom_image.dart';
import 'package:astroyoni/data/common/sized_box.dart';
import 'package:astroyoni/views/notification/notification_screen.dart';
import 'package:astroyoni/views/profile/edit_profile.screen.dart';
import 'package:astroyoni/views/requested/request_screen.dart';
import 'package:astroyoni/views/settings/settings_screen.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:astroyoni/views/wallet/wallet_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:url_launcher/url_launcher.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});
  @override
  Widget build(BuildContext context) {
    AuthController auth = Get.put(AuthController());
    return Scaffold(
      backgroundColor: Colors.white,
      // appBar: AdditionalAppBar(
      //   title: 'Profile',
      //   leading: IconButton(
      //       onPressed: () {
      //         Get.back();
      //       },
      //       icon: const Icon(
      //         Iconsax.close_circle,
      //         color: Colors.black,
      //         size: 25,
      //       )),
      // ),
      body: Obx(
        () => SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(top: 50),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(0.1)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: InkWell(
                      onTap: () {
                        Get.to(() => const EditProfilePage());
                      },
                      child: Row(
                        children: [
                          auth.userModel.value?.profilePhotoUrl != null
                              ? CustomImage(
                                  height: 60,
                                  width: 60,
                                  radius: 30,
                                  imageUrl:
                                      auth.userModel.value?.profilePhotoUrl ??
                                          '',
                                  isNetwork: true,
                                )
                              : const CustomImage(
                                  height: 60,
                                  width: 60,
                                  radius: 30,
                                  imageUrl: 'assets/images/user.png',
                                ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomText(
                                    textKey: auth.userModel.value?.name ?? '',
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500),
                                Row(
                                  children: [
                                    CustomText(
                                        textKey:
                                            auth.userModel.value?.phoneNo ?? '',
                                        fontSize: 14,
                                        color: Colors.black87),
                                    width10,
                                    GestureDetector(
                                        onTap: () {
                                          Get.to(() => const EditProfilePage());
                                        },
                                        child: const Icon(
                                          color: AppTheme.primaryColor,
                                          Iconsax.edit,
                                          size: 18,
                                        )),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          // const Icon(Icons.close,
                          //     size: 20, color: Colors.black),
                    IconButton(
                            onPressed: () {
                              Get.back();
                            },
                            icon: const Icon(
                              Iconsax.close_circle,
                              color: Colors.black,
                              size: 25,
                            )),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                //   children: [

                //     _buildProfileStats("Total Earning", "₹80,559.99"),
                //     _buildProfileStats("Total Services", "102"),
                //     _buildProfileStats("Total Login Hrs", "289 Hrs"),
                //   ],
                // ),

                const SizedBox(height: 20),

                // Options List

                Padding(
                  padding: const EdgeInsets.only(left: 2),
                  child: ListTile(
                    title: Row(
                      children: [
                        const CustomText(textKey: "My Wallet",fontSize: 15,),
                        width20,
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: AppTheme.primaryColor),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12.0, vertical: 4),
                            child: CustomText(
                              textKey:
                                  "₹  ${auth.userModel.value?.walletBalance ?? '0'}",
                              color: AppTheme.primaryColor,
                            ),
                          ),
                        )
                      ],
                    ),
                    leading: const Icon(
                      Iconsax.wallet,
                      color: AppTheme.primaryColor,
                    ),
                    onTap: () {
                      Get.to(() => WalletScreen());
                    },
                  ),
                ),
                // Divider(
                //   color: Colors.grey.shade300,
                // ),
                // _buildListItem(Iconsax.calendar, "Edit Profile", () {
                //   Get.to(const ProfileUpdateScreen());
                // }),
                Divider(
                  color: Colors.grey.shade200,
                ),
                _buildListItem(Iconsax.notification_bing, "Notifications", () {
                  Get.back();
                  Get.to(() => const NotificationScreen());
                }),
                Divider(
                  color: Colors.grey.shade200,
                ),
                _buildListItem(Iconsax.message_2, "Consultation Requests", () {
                  Get.back();
                  Get.to(() => const RequestScreen());
                }),
                Divider(
                  color: Colors.grey.shade200,
                ),
                _buildListItem(Iconsax.like_1, "Like us? Give us 5 stars",
                    () async {
                  final Uri url = Uri.parse(
                      "https://play.google.com/store/apps/details?id=com.astroyoni.astrologerapp");
                  if (!await launchUrl(url,
                      mode: LaunchMode.externalApplication)) {
                    throw Exception('Could not launch $url');
                  }
                }),
                Divider(
                  color: Colors.grey.shade200,
                ),
                _buildListItem(Iconsax.setting, "Settings", () {
                  Get.back();
                  Get.to(() => SettingsScreen());
                }),

                height10,
                const Divider(
                  color: AppTheme.primaryColor,
                  thickness: 0.5,
                ),
                height10,
                Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: const CustomText(textKey: 'Also Available On'),
                ),
                height15,
                Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () => _launchSocial("facebook"),
                        child: const CustomImage(
                          height: 35,
                          width: 35,
                          imageUrl: 'assets/images/Facebook.svg',
                        ),
                      ),
                      width5,
                      GestureDetector(
                        onTap: () => _launchSocial("instagram"),
                        child: const CustomImage(
                          height: 35,
                          width: 35,
                          imageUrl: 'assets/images/instagram.svg',
                        ),
                      ),
                      width5,
                      // GestureDetector(
                      //   onTap: () => _launchSocial("linkedin"),
                      //   child: const CustomImage(
                      //     height: 35,
                      //     width: 35,
                      //     imageUrl: 'assets/images/linkedin.svg',
                      //   ),
                      // ),
                      // width5,
                      GestureDetector(
                        onTap: () => _launchSocial("youtube"),
                        child: const CustomImage(
                          height: 35,
                          width: 35,
                          imageUrl: 'assets/images/youtube.svg',
                        ),
                      ),
                    ],
                  ),
                ),
                height15,
                Padding(
                  padding: const EdgeInsets.only(left: 16),
                  child: const CustomText(
                    textKey: 'Version 1.0.0  ',
                    color: Colors.green,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileStats(String title, String value) {
    return Column(
      children: [
        CustomText(textKey: title, fontSize: 12, color: Colors.grey),
        const SizedBox(height: 5),
        Text(value,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildListItem(IconData icon, String title, VoidCallback? onTap,
      {bool isLogout = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: ListTile(
        leading: Icon(
          icon,
          color: isLogout ? Colors.red : AppTheme.primaryColor,
          size: 24,
        ),
        title: CustomText(
            textKey: title,
            fontSize: 16,
            color: isLogout ? Colors.red : Colors.black),
        // trailing:
        //     const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey),
        onTap: onTap,
      ),
    );
  }
}

Future<void> _launchSocial(String platform) async {
  String url = '';
  switch (platform) {
    case 'facebook':
      url = 'https://www.facebook.com/profile.php?id=61579440725605';
      break;
    case 'instagram':
      url = 'https://www.instagram.com/astroyoni_app/';
      break;
    case 'linkedin':
      url =
          'https://www.instagram.com/astroyoni_app/'; // abhi linkedin ka insta link hi diya hai
      break;
    case 'youtube':
      url = 'https://www.youtube.com/@astroyoni_app';
      break;
  }

  final Uri uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } else {
    throw Exception('Could not launch $url');
  }
}
