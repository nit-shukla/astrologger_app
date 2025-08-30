import 'package:astroyoni/controller/astrologers/astrologer_controller.dart';
import 'package:astroyoni/data/common/app_bar/additional_app_bar.dart';
import 'package:astroyoni/data/common/no_data_widget.dart';
import 'package:astroyoni/utils/skeleton/astrologer_card.dart';
import 'package:astroyoni/views/widgets/astrologer_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class FavoriteAstrologerScreen extends StatefulWidget {
  FavoriteAstrologerScreen({super.key});

  @override
  State<FavoriteAstrologerScreen> createState() => _FavoriteAstrologerScreenState();
}

class _FavoriteAstrologerScreenState extends State<FavoriteAstrologerScreen> {
  final AstrologerController controller = Get.put(AstrologerController());

  Future<void> _onRefresh() async {
    await controller.getFavoriteAstrologers(); // your existing API method
  }
  @override
  void initState() {
    
    super.initState();
    controller.getAllChatReq();
    controller.getFavoriteAstrologers();  
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const AdditionalAppBar(title: 'Favorite Astrologer'),
      body: Obx(() {
        if (controller.isLoadingFav.value) {
          return ListView.builder(
                   
                      itemCount: 10,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      itemBuilder: (_, index) =>
                          const AstrologerCardSkeleton());
        } else if (controller.favAstroList.value.data == null ||
            controller.favAstroList.value.data!.isEmpty) {
          return RefreshIndicator(
            onRefresh: _onRefresh,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: const [
                SizedBox(height: 100),
                Center(
                  child: NoDataWidget(
                    icon: Iconsax.heart_slash,
                    title: "No Favorite Astrologer Found",
                    subTitle: "Your liked astrologers will appear here.",
                  ),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: _onRefresh,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: ListView.builder(
              itemCount: controller.favAstroList.value.data?.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (_, index) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: InkWell(
                  onTap: (){
                    print("data = ${controller.favAstroList.value.data![index]}");
                  },
                  child: AstrologerCard(
                    astro: controller.favAstroList.value.data![index].astrologer!,
              
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
