import 'dart:io';

import 'package:astroyoni/data/common/button/icon_button.dart';
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/data/common/sized_box.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

class AdditionalAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget? titleWid;
  final Color? bgColor;
  final List<Widget> action;
  final Widget? leading;
  final Color? contentColor;
  const AdditionalAppBar({super.key, required this.title, this.bgColor, this.action = const [], this.leading, this.contentColor, this.titleWid});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: bgColor ?? AppTheme.white,
      automaticallyImplyLeading: true,
      leading: leading ?? CommonIconButton(color: contentColor,),
      // leading: leading ?? const CommonIconButton(icon: Icons.arrow_back_ios ,),
      centerTitle: Platform.isIOS ? true : false,
      title: 
      titleWid ??  

      CustomText(
        maxLine: 1,
        textKey: title,
        fontSize: 18,
        fontWeight: FontWeight.w500,
        color: contentColor ??  AppTheme.black,
      ),
      actions: action, 
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kTextTabBarHeight);
}




class ChatAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget ?title;
  final Widget ?leading;

  final Color? bgColor;
  final List<Widget> action;

  const ChatAppBar(
      {super.key,
      required this.title,
      this.bgColor,
      this.action = const [],
      this.leading});

  @override
  Widget build(BuildContext context) {
    return AppBar(
       scrolledUnderElevation: 0,
      shadowColor: Colors.black,
      backgroundColor: bgColor ?? AppTheme.white,
      automaticallyImplyLeading: true,
      leading: leading ??
          const CommonIconButton(
          ),
      leadingWidth: 65,

      centerTitle: Platform.isIOS ? true : false,
      title: title,
      actions: action,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(70);
}
