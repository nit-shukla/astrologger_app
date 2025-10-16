import 'package:astroyoni/controller/auth/signup_controller.dart';
import 'package:astroyoni/data/common/app_bar/additional_app_bar.dart';
import 'package:astroyoni/data/common/button/cusyom_bg_button.dart';
import 'package:astroyoni/data/common/images/custom_image.dart';
import 'package:astroyoni/views/notification/notification_screen.dart';
import 'package:astroyoni/views/profile/edit_profile.screen.dart';
import 'package:astroyoni/views/requested/request_screen.dart';
import 'package:astroyoni/views/settings/privacy_policy_screen.dart';
import 'package:astroyoni/views/settings/support_screen.dart';
import 'package:astroyoni/views/settings/terms_screen.dart';
import 'package:astroyoni/views/wallet/wallet_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/data/common/sized_box.dart';
import 'package:astroyoni/views/theme/app_theme.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();

  static Widget _buildRatingBars() {
    List<int> ratingPercents = [60, 20, 10, 5, 5];
    return Column(
      children: List.generate(5, (i) {
        int stars = 5 - i;
        return Row(
          children: [
            CustomText(textKey: stars.toString()),
            width5,
            SizedBox(
              width: 100,
              height: 6,
              child: LinearProgressIndicator(
                value: ratingPercents[i] / 100,
                color: Colors.orange,
                backgroundColor: Colors.orange.shade100,
              ),
            ),
          ],
        );
      }),
    );
  }
}

class _ProfileScreenState extends State<ProfileScreen> {
  final controller = Get.put(AuthController());
  
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AdditionalAppBar(title: 'Profile',
         action: [
            GestureDetector(
              onTap: (){
                if(controller.isNotLoggedIn()){
                  return;
                }
                Get.to(()=>const NotificationScreen());
              },
              child: const Icon(
                Iconsax.notification,
                size: 22,
              ),
            ),
            width15,
            GestureDetector(
                onTap: () {
                  if(controller.isNotLoggedIn()){
                  return;
                 }
                  Get.to(const EditProfilePage());
                },
                child: const Icon(
                  Iconsax.edit,
                  size: 22,
                )),
            width15
          ],
          
          leading: Icon(Iconsax.profile_2user),
        ),
        body: Obx(
          () => ListView(
            padding: const EdgeInsets.all(12),
            children: [
              Center(
                child: Column(
                  children: [
                    controller.userModel.value?.profilePhotoUrl != null
                        ? CustomImage(
                            height: 100,
                            width: 100,
                            radius: 50,
                            imageUrl:
                                controller.userModel.value?.profilePhotoUrl ?? '',
                            isNetwork: true,
                          )
                        : const CustomImage(
                            height: 100,
                            width: 100,
                            radius: 50,
                            imageUrl: 'assets/images/user.jpeg',
                          ),
                    height10,
                    CustomText(
                      textKey: controller.userModel.value?.name ?? '',
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    controller.isLogin.value ? 
                    CustomText(
                        textKey: "+91 ${controller.userModel.value?.phoneNo}") : 
                    const CustomText(textKey: "User"),    
                    height20,
                    // Experience | Rating | Clients
                    // Container(
                    //   padding: const EdgeInsets.symmetric(vertical: 12),
                    //   decoration: BoxDecoration(
                    //     color: Colors.grey.shade50,
                    //     borderRadius: BorderRadius.circular(10),
                    //     border: Border.all(color: Colors.grey.shade300),
                    //   ),
                    //   child:
                    //       Padding(
                    //         padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    //         child: Row(
                    //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //           children: [
                    //             Row(
                    //               children: [
                    //                 _buildStatColumn("Experience", "15 Years"),
                    //                 width10,

                    //               ],
                    //             ),
                    //             Container(height: 40, width: 1, color: Colors.grey.shade300),

                    //             Row(
                    //               children: [
                    //                 _buildStatColumn("Rating ", "4.5 ★"),
                    //                 width10,

                    //               ],
                    //             ),
                    //         Container(height: 40, width: 1, color: Colors.grey.shade300),

                    //             _buildStatColumn("Clients", "1566"),

                    //           ],

                    //                             ),
                    //       ),
                    // ),
                    height20,
                    // Wallet
                    Container(
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor,
                        borderRadius: BorderRadius.circular(5),
                      ),
                      padding: const EdgeInsets.all(12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                           CustomText(
                             textKey: "₹  ${controller.userModel.value?.walletBalance ?? '0'}",
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                          ElevatedButton(
                            onPressed: () {
                              if(controller.isNotLoggedIn()){
                                return;
                              }
                              Get.to(()=>WalletScreen());
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.orange,
                            ),
                            child: const CustomText(textKey: "Add Money"),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              height20,
              // Tabs
              // const TabBar(
              //   labelColor: Colors.orange,
              //   unselectedLabelColor: Colors.grey,
              //   indicatorColor: Colors.orange,
              //   tabs: [Tab(text: "About"), Tab(text: "Reviews")],
              // ),
              // SizedBox(
              //   height: 400,
              //   child: TabBarView(
              //     children: [
              //       /// -------- ABOUT TAB --------
              //       Padding(
              //         padding: const EdgeInsets.all(12),
              //         child: Column(
              //           crossAxisAlignment: CrossAxisAlignment.start,
              //           children: [
              //             const CustomText(
              //               textKey:
              //                   "Kevin is a certified astrologer with 15+ years of experience in Vedic, Tarot, and Numerology. Trusted by thousands of clients across India.",
              //               fontSize: 14,
              //             ),
              //             height20,
              //             const CustomText(
              //               textKey: "User Photos",
              //               fontWeight: FontWeight.bold,
              //             ),
              //             height10,
              //             SizedBox(
              //               height: 60,
              //               child: ListView.separated(
              //                 scrollDirection: Axis.horizontal,
              //                 itemCount: 5,
              //                 itemBuilder: (_, index) => const CircleAvatar(radius: 25),
              //                 separatorBuilder: (_, __) => width10,
              //               ),
              //             ),
              //             height20,
              //             const CustomText(textKey: "Skills", fontWeight: FontWeight.bold),
              //             height10,
              //             Wrap(
              //               spacing: 8,
              //               children: [
              //                 _chip("Vedic"),
              //                 _chip("Tarot"),
              //                 _chip("Numerology"),
              //                 _chip("Palmistry"),
              //               ],
              //             ),
              //             height20,
              //             const CustomText(textKey: "Languages", fontWeight: FontWeight.bold),
              //             height10,
              //             Wrap(
              //               spacing: 8,
              //               children: [_chip("Hindi"), _chip("English")],
              //             )
              //           ],
              //         ),
              //       ),

              //       /// -------- REVIEW TAB --------
              //       Padding(
              //         padding: const EdgeInsets.all(12),
              //         child: Column(
              //           crossAxisAlignment: CrossAxisAlignment.start,
              //           children: [
              //             Row(
              //               children: [
              //                 // Average rating
              //                 Column(
              //                   children: const [
              //                     CustomText(
              //                       textKey: "4.5",
              //                       fontSize: 26,
              //                       fontWeight: FontWeight.bold,
              //                     ),
              //                     CustomText(textKey: "Rating"),
              //                   ],
              //                 ),
              //                 width20,
              //                 Column(
              //                   children: const [
              //                     CustomText(
              //                       textKey: "134",
              //                       fontSize: 20,
              //                       fontWeight: FontWeight.bold,
              //                     ),
              //                     CustomText(textKey: "Reviews"),
              //                   ],
              //                 ),
              //                 width20,
              //                 Expanded(child: _buildRatingBars()),
              //               ],
              //             ),
              //             height20,
              //             const CustomText(
              //               textKey: "User Reviews",
              //               fontWeight: FontWeight.bold,
              //             ),
              //             height10,
              //             Expanded(
              //               child: ListView.builder(
              //                 physics: const NeverScrollableScrollPhysics(),
              //                 itemCount: 3,
              //                 itemBuilder: (_, index) => ListTile(
              //                   leading: const CircleAvatar(),
              //                   title:  CustomText(textKey: "User ${index + 1}"),
              //                   subtitle: const CustomText(
              //                       textKey: "Great astrologer, very insightful!"),
              //                   trailing: const CustomText(textKey: "5 ★"),
              //                 ),
              //               ),
              //             )
              //           ],
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
              // height20,
              // Settings
              SwitchListTile(
                title: const CustomText(textKey: "Notification"),
                value: true,
                onChanged: (_) {
                },
              ),
               ListTile(
                 onTap: (){
                  Get.to( ()=> const SupportScreen());    
                },
                title: const CustomText(textKey: "Support"),
                subtitle:
                    const CustomText(textKey: "Need help? Reach us on support.com", fontSize: 14,),
              ),

               ListTile(
                 onTap: (){
                  if(controller.isNotLoggedIn()){
                                return;
                              }
                  Get.to( ()=> const RequestScreen());    
                },
                title: const CustomText(textKey: "Requested History"),
                // subtitle:
                //     const CustomText(textKey: "Need help? Reach us on support.com", fontSize: 14,),
              ),
               ListTile(
                onTap: (){
                },
                title: const CustomText(textKey: "Give us feedback")),
               ListTile(
                  onTap: (){
                    Get.to(const TermsAndConditionsScreen(
                      url: "https://www.astroyoni.com/privacy-policy",
                      title: "Terms and Conditions",
                    ));
                  },
                  title: const CustomText(textKey: "Terms and Conditions" , 
                   
                  )),
               ListTile(
                onTap: (){
                  Get.to(const PrivacyPolicyScreen());    
                },
                title: const CustomText(textKey: "Privacy Policy")),
              const ListTile(
                
                  title: CustomText(textKey: "Like us? Give us 5 stars")),
              height10,
              if(controller.isLogin.value)
              CustomOutlinedButton(
                  text: 'Logout',
                  onTap: () {
                    controller.logout();
                  }),
              height10,
 if(controller.isLogin.value)
              CustomOutlinedButton(
                text: 'Delete Account',
                onTap: () {},
                borderColor: Colors.red,
                textColor: Colors.red,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatColumn(String value, String label) {
    return Column(
      children: [
        CustomText(textKey: value, fontWeight: FontWeight.bold),
        height5,
        CustomText(textKey: label, fontSize: 12, color: Colors.grey),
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
