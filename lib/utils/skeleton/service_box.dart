
import 'package:astroyoni/data/common/sized_box.dart';
import 'package:astroyoni/utils/skeleton/rect_skeleton.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';



class ServiceBoxSkeleton extends StatelessWidget {
  const ServiceBoxSkeleton({super.key});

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
        child: const Padding(
          padding: EdgeInsets.all(15.0),
          child: Row(
            children: [
              RectSkeleton(width: 100, height: 110),
              width15,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RectSkeleton(width: double.infinity, height: 20),
                    height10,
                    RectSkeleton(width: double.infinity, height: 15),
                    height5,
                    RectSkeleton(width: double.infinity, height: 15),
                    height5,
                    RectSkeleton(width: double.infinity, height: 15),
                    height5,
                    RectSkeleton(width: double.infinity, height: 15),
                    height5,
                    
                  ],
                ),
              ),
            ],
          )
        ),
      ),
    );
  }
}
