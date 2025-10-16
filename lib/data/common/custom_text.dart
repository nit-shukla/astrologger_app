import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../views/theme/app_theme.dart';

class CustomText extends StatelessWidget {
  final String textKey;
  final double? fontSize;
  final Color? color;
  final FontWeight fontWeight;
  final TextAlign textAlign;
  final int maxLine;

  const CustomText({
    super.key,
    required this.textKey,
    this.fontSize,
    this.color,
    this.fontWeight = FontWeight.normal,
    this.textAlign = TextAlign.start,
    this.maxLine = 4,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      maxLines: maxLine,
      textKey.tr, // Localization support
      overflow: TextOverflow.ellipsis,
      style: GoogleFonts.inter( // Apply Google Fonts
        fontSize: fontSize ?? 14,
        color: color ?? Colors.black,
        fontWeight: fontWeight,
      ),
      textAlign: textAlign,
    );
  }
}

class CustomReadMoreText extends StatefulWidget {
  final String textKey;
  final double? fontSize;
  final Color? color;
  final FontWeight fontWeight;
  final TextAlign textAlign;
  final int maxLine;
  final bool showReadMore;

  const CustomReadMoreText({
    super.key,
    required this.textKey,
    this.fontSize,
    this.color,
    this.fontWeight = FontWeight.normal,
    this.textAlign = TextAlign.start,
    this.maxLine = 4,
    this.showReadMore = false,
  });

  @override
  State<CustomReadMoreText> createState() => CustomReadMoreTextState();
}

class CustomReadMoreTextState extends State<CustomReadMoreText> {
  bool isExpanded = false;
  bool showReadMoreButton = false;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Build the text span
        final textSpan = TextSpan(
          text: widget.textKey.tr,
          style: GoogleFonts.poppins(
            fontSize: widget.fontSize ?? 15,
            color: widget.color ?? Color(0xff1F1F1F),
            fontWeight: widget.fontWeight,
          ),
        );

        // Check if text needs a "Read More"
        final textPainter = TextPainter(
          text: textSpan,
          maxLines: widget.maxLine,
          textDirection: TextDirection.ltr,
        )..layout(maxWidth: constraints.maxWidth);

        if (widget.showReadMore) {
          showReadMoreButton = textPainter.didExceedMaxLines;
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text.rich(
              textSpan,
              maxLines: isExpanded ? null : widget.maxLine,
              overflow: isExpanded ? null : TextOverflow.ellipsis,
              textAlign: widget.textAlign,
            ),
            if (showReadMoreButton)
              GestureDetector(
                onTap: () {
                  setState(() {
                    isExpanded = !isExpanded;
                  });
                },
                child: Text(
                  isExpanded ? 'Read Less' : 'Read More',
                  style: GoogleFonts.poppins(
                    fontSize: widget.fontSize != null ? widget.fontSize! - 2 : 14,
                    color: Theme.of(context).primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class CustomTitleText extends StatelessWidget {
  final String textKey;
  final double? fontSize;
  final Color? color;
  final FontWeight fontWeight;
  final TextAlign textAlign;

  const CustomTitleText({
    super.key,
    required this.textKey,
    this.fontSize,
    this.color,
    this.fontWeight = FontWeight.w500,
    this.textAlign = TextAlign.start,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      textKey.tr, // Localization support
      style: GoogleFonts.poppins( // Apply Google Fonts
        fontSize: fontSize ?? 18,
        color: color ?? Colors.black,
        fontWeight: fontWeight,
      ),
      textAlign: textAlign,
    );
  }
}

class CustomDynamicText extends StatelessWidget {
  final String textKey;
  final double? fontSize;
  final Color? color;
  final FontWeight fontWeight;
  final TextAlign textAlign;
  final int maxLine;

  const CustomDynamicText({
    super.key,
    required this.textKey,
    this.fontSize,
    this.color,
    this.fontWeight = FontWeight.normal,
    this.textAlign = TextAlign.start,
    this.maxLine = 2,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      maxLines: maxLine,
      textKey.capitalizeFirst ?? '', // Capitalize the first letter
      overflow: TextOverflow.ellipsis,
      style: GoogleFonts.poppins( // Apply Google Fonts
        fontSize: fontSize ?? 16,


        color: color ?? AppTheme.astrologerNameColor,







        fontWeight: fontWeight,
      ),
      textAlign: textAlign,
    );
  }
}
