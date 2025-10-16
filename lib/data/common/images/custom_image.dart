import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomImage extends StatelessWidget {
  final double height;
  final double width;
  final String imageUrl;
  final BoxFit fit;
  final bool isNetwork;
  final double radius;
  final Color? color;
  const CustomImage({
    super.key,
    this.height = 100,
    this.width = 100,
    this.color,
    this.imageUrl = 'assets/images/user.jpeg',
    this.fit = BoxFit.cover,
    this.isNetwork = false,
    this.radius = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    if (imageUrl.contains('.svg')) {
      if (isNetwork) {
        return ClipRRect(
            borderRadius: BorderRadius.circular(radius),
            child: SvgPicture.network(
              color: color,
              imageUrl,
              height: height,
              width: width,
              fit: fit,
            ));
      }
      return SvgPicture.asset(
        imageUrl,
        height: height,
        width: width,
        fit: fit,
        color: color,
      );
    } else if (imageUrl.contains('.png') ||
        imageUrl.contains('.jpg') ||
        imageUrl.contains('.jpeg') ||
        imageUrl.contains('.webp') ||
        imageUrl.contains('.gif')) {
      if (isNetwork) {
        return ClipRRect(
            borderRadius: BorderRadius.circular(radius),
            child:

                // CachedNetworkImage(imageUrl: imageUrl, height: height, width: width, fit: fit,
                //   fadeInDuration: const Duration(seconds: 1),
                //   // placeholder: (context, url) => const Center(
                //   // child: CircularProgressIndicator(color: TColors.primary,
                //   // ),
                // // ),
                // errorWidget: (context, url, error) =>  Center(
                //   child: ClipRRect(
                //     borderRadius: BorderRadius.circular(radius),
                //     child: Image.asset('assets/images/user.jpeg' ,
                //       height: height,
                //       width: width,
                //     ),
                //   )
                // ),
                // )

                Image.network(
              imageUrl,
              height: height,
              width: width,
              fit: fit,
            ));
      }
    }
    if (isNetwork) {
      return ClipRRect(
          borderRadius: BorderRadius.circular(radius),
          child: Image.network(
            imageUrl,
            height: height,
            width: width,
            fit: fit,
          ));
    }
    return ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Image.asset(
          imageUrl,
          height: height,
          width: width,
          fit: fit,
        ));
  }
}

class CustomFileImage extends StatelessWidget {
  final double height;
  final double width;
  final String imageUrl;
  final BoxFit fit;
  final double radius;
  const CustomFileImage({
    super.key,
    this.height = 100,
    this.width = 100,
    required this.imageUrl,
    this.fit = BoxFit.cover,
    this.radius = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Image.file(
          File(imageUrl),
          height: height,
          width: width,
          fit: fit,
        ));
  }
}

class CustomNetworkImage extends StatelessWidget {
  final double height;
  final double width;
  final String imageUrl;
  final BoxFit fit;
  final bool isNetwork;
  final double radius;
  const CustomNetworkImage({
    super.key,
    this.height = 100,
    this.width = 100,
    this.imageUrl = 'https://picsum.photos/200/300',
    this.fit = BoxFit.cover,
    this.isNetwork = false,
    this.radius = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Image.network(
          imageUrl,
          height: height,
          width: width,
          fit: fit,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Container(
              height: height,
              width: width,
              color: Colors.grey.shade200,
              child: const Center(
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                ),
              ),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return Container(
              height: height,
              width: width,
              color: Colors.grey.shade200,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(radius),
                child: Image.asset(
                  'assets/images/user.jpeg',
                  height: height,
                  width: width,
                  fit: fit,
                ),
              ),
            );
          },
        ));
  }
}
