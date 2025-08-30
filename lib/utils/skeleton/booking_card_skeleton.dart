
import 'package:astroyoni/data/common/sized_box.dart';
import 'package:astroyoni/utils/skeleton/rect_skeleton.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BookingCardSkeleton extends StatelessWidget {
  final bool isbutton;
  const BookingCardSkeleton({super.key , this.isbutton = false });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 2,
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        margin: const EdgeInsets.only(top: 10),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(10),
        ),
        // height: 194,
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RectSkeleton(width: Get.width * 0.6, height: 20),
              height10,
              RectSkeleton(width: Get.width * 0.85, height: 15),
              height5,
              RectSkeleton(width: Get.width * 0.6, height: 15),
              height5,
              RectSkeleton(width: Get.width * 0.8, height: 15),
              height10,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RectSkeleton(
                    width: Get.width * 0.4,
                    height: 35,
                    borderRadius: 30,
                  ),
                  RectSkeleton(
                    width: Get.width * 0.4,
                    height: 28,
                    borderRadius: 5
                  ),
                ],
              ),
              isbutton ?
              Column(
                children: [
                  height10,
              RectSkeleton(width: Get.width * 0.6, height: 20),
              height10,
              RectSkeleton(width: Get.width*0.97, height: 2),
              
              height15,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                 RectSkeleton(
                    width: Get.width * 0.4,
                    height: 40,
                    borderRadius: 5
                  ),
                  RectSkeleton(
                    width: Get.width * 0.4,
                    height: 40,
                    borderRadius: 5
                  ),
                ],
              ),
              
                ],
              ) : SizedBox(),
            ],
          )
        ),
      ),
    );
  }
}
