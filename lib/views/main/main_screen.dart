import 'package:astroyoni/controller/astrologers/astrologer_controller.dart';
import 'package:astroyoni/controller/auth/signup_controller.dart';
import 'package:astroyoni/controller/main/main_controller.dart';
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/data/common/images/custom_image.dart';
import 'package:astroyoni/data/common/sized_box.dart';
import 'package:astroyoni/data/services/socket/socket_service.dart';
import 'package:astroyoni/data/services/zego/audio/audio_call_controller.dart';
import 'package:astroyoni/views/astrologer/favorite_astrologer_screen.dart';
import 'package:astroyoni/views/astrologer/search_astrologer_screen.dart';
import 'package:astroyoni/views/call/call_screen.dart';
import 'package:astroyoni/views/chat/chat_screen.dart';
import 'package:astroyoni/views/history/history_screen.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:astroyoni/views/video/video_screen.dart';
import 'package:astroyoni/views/wallet/wallet_screen.dart';
import 'package:astroyoni/views/widgets/sidebar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:upgrader/upgrader.dart';

class MainScreen extends StatefulWidget {
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  final MainController mainController = Get.put(MainController());
  AuthController auth = Get.put(AuthController());
  AstrologerController astro = Get.put(AstrologerController());
  AudioCallController callServiceController = Get.put(AudioCallController());
  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    auth.getBannerData();
    if (await auth.isLoggedIn()) {
      await auth.getProfile();
      callServiceController.initZego();
      EchoService.initialize();
    }
  }

  final pages = [
    const CallScreen(),
    const VideoScreen(),
    const ChatScreen(),
    // const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() => UpgradeAlert(
        showIgnore: true,
        showLater: true,
        showReleaseNotes: false,
        barrierDismissible: false,
        upgrader: Upgrader(
          durationUntilAlertAgain: const Duration(seconds: 5),
        ),
        child: Scaffold(
            drawer: const Sidebar(),
            backgroundColor: Colors.white,
            appBar:
                // mainController.currentIndex.value != 3
                //     ?
                PreferredSize(
              preferredSize: const Size.fromHeight(70),
              child: AppBar(
                backgroundColor: Colors.white,
                elevation: 1,
                surfaceTintColor: Colors.transparent,
                leadingWidth: 60,
                leading: GestureDetector(
                  onTap: () {},
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10.0, top: 8),
                    child: Stack(
                      children: [
                        Builder(
                          builder: (context) {
                            return GestureDetector(
                              onTap: () {
                                if (auth.isNotLoggedIn()) {
                                  return;
                                }
                                Scaffold.of(context).openDrawer();
                              },
                              child: CircleAvatar(
                                radius: 22,
                                backgroundColor:
                                    AppTheme.primaryColor.withOpacity(0.2),
                                child: CustomNetworkImage(
                                  height: 44,
                                  width: 44,
                                  radius: 22,
                                  isNetwork: true,
                                  imageUrl: auth
                                          .userModel.value?.profilePhotoUrl ??
                                      'https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png',
                                ),
                              ),
                            );
                          },
                        ),
                        // Positioned icon button (optional)
                        Positioned(
                          bottom: 2,
                          right: 2,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border:
                                  Border.all(color: Colors.black38, width: 0.4),
                              shape: BoxShape.circle,
                            ),
                            child: const Padding(
                              padding: EdgeInsets.all(2.0),
                              child: Icon(Iconsax.menu_1,
                                  color: Colors.black, size: 15),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                titleSpacing: 0,
                title: Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: Row(
                    children: [
                      if (auth.userModel.value?.name != null)
                        CustomDynamicText(
                          textKey: auth.userModel.value!.name!.length > 7
                              ? "${auth.userModel.value!.name!.substring(0, 6)}..."
                              : auth.userModel.value?.name ?? '',
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      if (!auth.isLogin.value)
                        const CustomText(textKey: "User"),
                      const SizedBox(width: 12),
                    ],
                  ),
                ),
                actions: [
                  GestureDetector(
                    onTap: () {
                      if (auth.isNotLoggedIn()) {
                        return;
                      }
                      Get.to(() => WalletScreen());
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppTheme.walletchangeColor,
                        ),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Row(
                        children: [
                          const Icon(Iconsax.wallet,
                              size: 16, color: AppTheme.walletchangeColor),
                          const SizedBox(width: 2),
                          CustomText(
                            textKey:
                                "₹ ${auth.userModel.value?.walletBalance ?? '0'}",
                            color: AppTheme.walletchangeColor,
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                          const SizedBox(width: 2),
                          const InkWell(
                            child: Icon(Iconsax.add_circle5,
                                size: 16, color: AppTheme.walletchangeColor),
                          ),
                        ],
                      ),
                    ),
                  ),
                  width10,
                  InkWell(
                    onTap: () {
                      if (auth.isNotLoggedIn()) {
                        return;
                      }
                      Get.to(() => const SearchAstrologerScreen());
                    },
                    child: const Icon(Iconsax.search_normal_1,
                        size: 22, color: AppTheme.walletchangeColor),
                  ),
                  width10,
                  InkWell(
                      onTap: () {
                        if (auth.isNotLoggedIn()) {
                          return;
                        }
                        Get.to(() => const HistoryScreen());
                      },
                      child: const Icon(Iconsax.clock,
                          size: 22, color: AppTheme.walletchangeColor)),
                  width10,
                  InkWell(
                      onTap: () {
                        if (auth.isNotLoggedIn()) {
                          return;
                        }
                        Get.to(() => FavoriteAstrologerScreen());
                      },
                      child: const Icon(Iconsax.heart,
                          size: 22, color: AppTheme.walletchangeColor)),
                  width10,
                ],
              ),
            ),
            // : null,
            body: pages[mainController.currentIndex.value],
            bottomNavigationBar: SizedBox(
              height: 75,
              child: BottomNavigationBar(
                type: BottomNavigationBarType.fixed,
                backgroundColor: Colors.white,
                elevation: 10,
                selectedItemColor: AppTheme.primaryColor,
                unselectedItemColor: Colors.grey,
                selectedFontSize: 14,
                unselectedFontSize: 14,
                currentIndex: mainController.currentIndex.value,
                onTap: mainController.changeTab,
                iconSize: 26,
                items: const [
                  BottomNavigationBarItem(
                    icon: Icon(
                      Iconsax.call,
                      size: 19,
                    ),
                    label: 'Call',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(
                      Iconsax.video,
                      size: 19,
                    ),
                    label: 'Video',
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(
                      Iconsax.message,
                      size: 19,
                    ),
                    label: 'Chat',
                  ),
                  // BottomNavigationBarItem(
                  //   icon: Icon(
                  //     Iconsax.user,
                  //     size: 22,
                  //   ),
                  //   label: 'Profile',
                  // ),
                ],
              ),
            ))));
  }
}
