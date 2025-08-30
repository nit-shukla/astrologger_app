import 'package:astroyoni/data/common/sized_box.dart';
import 'package:astroyoni/utils/skeleton/rect_skeleton.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NotitificationSkeleton extends StatelessWidget {
  const NotitificationSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: Colors.grey.shade300,
                    width: 1,
                  ),
                ),
      height: 100,
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            RectSkeleton(width: 50, height: 50 , borderRadius: 25,),
            width15,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                RectSkeleton(width: Get.width*0.6, height: 15),
                 height10,
                RectSkeleton(width: Get.width*0.7, height: 15),
                height10,
                  RectSkeleton(width: Get.width*0.5, height: 10),
              ],
            )
          ],
        ),
      ),
    );
  }
}