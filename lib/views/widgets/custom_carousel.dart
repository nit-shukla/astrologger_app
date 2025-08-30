import 'package:astroyoni/controller/auth/signup_controller.dart';
import 'package:astroyoni/data/common/images/custom_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomCarousel extends StatefulWidget {
  const CustomCarousel({super.key});

  @override
  CustomCarouselState createState() => CustomCarouselState();
}

class CustomCarouselState extends State<CustomCarousel> {
  AuthController authController = Get.put(AuthController());
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
      ),
      child: Obx(
        () => authController.isLoadingBanner.value
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : CarouselSlider(
                items: authController.bannerData.value.data!.map((imagePath) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: CustomImage(
                      isNetwork: true,
                      imageUrl: imagePath.image ?? '',
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  );
                }).toList(),
                options: CarouselOptions(
                  height: 190,
                  viewportFraction: 1,
                  initialPage: 0,
                  enableInfiniteScroll: true,
                  autoPlay: true,
                  autoPlayInterval: const Duration(seconds: 4), // 4 sec rukega
                  autoPlayAnimationDuration:
                      const Duration(milliseconds: 1300), // smooth slide
                  autoPlayCurve: Curves.easeInOut,
                  enlargeCenterPage: true,
                  enlargeFactor: 0.7,
                  scrollDirection: Axis.horizontal,
                ),
              ),
      ),
    );
  }
}
