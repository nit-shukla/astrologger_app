import 'package:astroyoni/data/common/sized_box.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:shimmer/shimmer.dart';


Widget buildReceiverMessageShimmer() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 15.0),
    child: Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Align(
        alignment: Alignment.topLeft,
        child: Container(
          width: Get.width*0.4,
          height: Get.height*0.07, // Adjust height as needed
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(10),
              bottomLeft: Radius.circular(10),
              bottomRight: Radius.circular(10),
            ),
          ),
        ),
      ),
    ),
  );
}

Widget buildSenderMessageShimmer() {
  return Padding(
    padding:  EdgeInsets.symmetric(vertical : Get.height*0.003, horizontal: 15.0),
    child: Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Align(
        alignment: Alignment.topRight,
        child: Container(
          width: Get.width*0.4,
          height: 60.0, // Adjust height as needed
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10.0),
              bottomLeft: Radius.circular(10.0),
              bottomRight: Radius.circular(10.0),
            ),
          ),
        ),
      ),
    ),
  );
}

Widget buildSendMessage() {
  return Padding(
    padding:  EdgeInsets.symmetric(horizontal: 15.0,vertical: Get.height*0.07),
    child: Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: Get.height*0.06, // Adjust height as needed
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30)
              ),
            ),
          ),
          width10,
          Container(
            width: 50,
            height: 50, // A// Adjust height as needed
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(50)
            ),
          ),
        ],
      ),
    ),
  );
}


