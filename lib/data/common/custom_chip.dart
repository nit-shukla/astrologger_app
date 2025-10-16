import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/material.dart';

class CustomChip extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onTap;
  final String label;

  const CustomChip({
    super.key,
    required this.isSelected,
    required this.onTap,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(30),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.languageSelectedColor : Colors.white,
          //AppTheme.primaryColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: AppTheme.primaryColor),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: CustomText(
                textKey: label,
                fontSize: 14,
                color: isSelected ? AppTheme.primaryColor : AppTheme.primaryColor,
              ),
            ),
            const SizedBox(width: 6),
            Icon(
              isSelected ? Icons.check : Icons.add,
              size: 14,
              color: isSelected ? AppTheme.primaryColor : AppTheme.primaryColor,
            )
          ],
        ),
      ),
    );
  }
}
