import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/data/common/images/custom_image.dart';
import 'package:astroyoni/data/common/sized_box.dart';
import 'package:flutter/material.dart';


class NoDataFound extends StatelessWidget {
  final String message;
  final String image;
  final double height;
  final double width;

  const NoDataFound({
    super.key,
    this.message = 'No Data Found',
    this.image = 'assets/images/no_data.gif',
    this.height = 230,
    this.width = 230,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CustomImage(
            height: height,
            width: width,
            imageUrl: image,
            fit: BoxFit.cover,
          ),
          height15,
          CustomTitleText(
            textKey: message,
            fontSize: 18,
          ),
          height15,
        ],
      ),
    );
  }
}
