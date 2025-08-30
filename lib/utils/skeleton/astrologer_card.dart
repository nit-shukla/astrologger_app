import 'package:astroyoni/data/common/sized_box.dart';
import 'package:astroyoni/utils/skeleton/rect_skeleton.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AstrologerCardSkeleton extends StatelessWidget {
  const AstrologerCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: Colors.grey.shade300,
                    width: 1,
                  ),
                ),
      height: 215,
      child:  Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const RectSkeleton(width: 80, height: 80),
                width10,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RectSkeleton(width: Get.width * 0.3, height: 15),
                    height10,
                     RectSkeleton(width: Get.width * 0.4, height: 15),
                      height10,
                      RectSkeleton(width: Get.width * 0.5, height: 15),
                  ],
                ),
                const Column(
                  children: [
                    RectSkeleton(width: 50, height: 30),
                    height10,
                    RectSkeleton(width: 40, height: 10),

                  ],
                )
              ],
            ),
            height15,
            Row(
              children: [
                RectSkeleton(width: Get.width*0.14, height: 30 , borderRadius: 40,),
                width10,
                RectSkeleton(width: Get.width*0.19, height: 30 , borderRadius: 40,),
                 width10,
                RectSkeleton(width: Get.width*0.2, height: 30 , borderRadius: 40,),
                 width10,
                RectSkeleton(width: Get.width*0.13, height: 30 , borderRadius: 40,),
              ],
            ),
            height10,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                RectSkeleton(width: Get.width * 0.4, height: 15),
                
               const RectSkeleton(width: 80, height: 40),

              ],
            ),
          ],
        )
      ),
    );
  }
}