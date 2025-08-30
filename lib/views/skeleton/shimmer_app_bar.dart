
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ShimmerAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      leadingWidth: 100,
      leading: Row(
        children: [
           Padding(
             padding: const EdgeInsets.only(left:15.0),
             child: Shimmer.fromColors(
                baseColor: Colors.grey[300]!,
                highlightColor: Colors.grey[100]!,
                child: GestureDetector(
                  onTap: (){
                    Get.back();
                  },
                  child: const Icon(
                      Icons.arrow_back_ios,
                      size: 25,
                    ),
                ),
                       ),
           ),
          Padding(
            padding: const EdgeInsets.only(left: 10.0, top: 5, bottom: 5),
            child: Shimmer.fromColors(
              baseColor: Colors.grey[300]!,
              highlightColor: Colors.grey[100]!,
              child: CircleAvatar(
                backgroundColor: Colors.grey[300],
              ),
            ),
          ),
        ],
      ),
      actions: [
        Shimmer.fromColors(
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: IconButton(
              icon: const Icon(
                Icons.more_vert,
                size: 25,
              ),
              onPressed: () {},
            ),
          ),
        )
      ],
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              height: 16,
              width: 160,
              color: Colors.grey[300],
            ),
          ),
          const SizedBox(height: 4),
          Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Container(
              height: 12,
              width: 100,
              color: Colors.grey[300],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}