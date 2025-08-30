import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class RectSkeleton extends StatelessWidget {
  final double width;
  final double height;
  final double borderRadius;
  const RectSkeleton(
      {super.key,
      required this.width,
      required this.height,
      this.borderRadius = 10.0});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      width: width,
      height: height,
      child: Shimmer.fromColors(
          period: const Duration(seconds: 2),
          baseColor: Colors.grey[300]!,
          highlightColor: Colors.grey[100]!,
          child: Container(
            width: width,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(borderRadius),
            ),
            height: height,
          )),
    );
  }
}
