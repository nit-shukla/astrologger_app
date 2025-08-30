import 'package:astroyoni/data/common/custom_text.dart';
import 'package:flutter/material.dart';

class NoDataWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subTitle;

  const NoDataWidget({
    super.key,
    required this.icon,
    required this.title,
    this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 60, color: Colors.grey.shade400),
          const SizedBox(height: 16),
          CustomText(
            textKey:  title,
             fontSize: 18, fontWeight: FontWeight.w600,
            textAlign: TextAlign.center,
          ),
          if (subTitle != null) ...[
            const SizedBox(height: 8),
            CustomText(
             textKey: subTitle!,
             color: Colors.grey.shade600, fontSize: 12,
              textAlign: TextAlign.center,
            ),
          ]
        ],
      ),
    );
  }
}
