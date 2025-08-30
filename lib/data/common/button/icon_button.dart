import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class CommonIconButton extends StatelessWidget {
  final IconData ? icon;
  final VoidCallback ? onTap;
  final double size;
  final Color? color;
  final Color? splashColor;
  final Color? backgroundColor;

  const CommonIconButton({
    super.key,
   this.icon,
     this.onTap,
    this.size = 22,
    this.color,
    this.splashColor,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor ?? Colors.transparent,
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap ?? (){
          Get.back();
        },
        borderRadius: BorderRadius.circular(50), // Circular splash effect
        splashColor: Colors.grey.shade200,
        child: Padding(
          padding: const EdgeInsets.all(0), // Adjust padding for better touch area
          child: Icon(
            icon ?? Iconsax.arrow_left4,
            size: size,
            color: color ?? AppTheme.black, // Default to theme color
          ),
        ),
      ),
    );
  }
}


class CommonIcon extends StatelessWidget {
  final IconData ? icon;
  final double size;
  final Color? color;


  const CommonIcon({
    super.key,
   this.icon,
    this.size = 22,
    this.color,
 
  });

  @override
  Widget build(BuildContext context) {
    return Icon(
            icon ?? Iconsax.arrow_left4,
            size: size,
            color: color ?? AppTheme.border, // Default to theme color
    );
  }
}
