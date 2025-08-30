
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/material.dart';



class CustomDropdownField extends StatelessWidget {
  final List items;
  final String hintText;
  final dynamic value;
  final Function(String?) onChanged;
  final String? Function(String?)? validator;

  const CustomDropdownField({
    super.key,
    required this.items,
    required this.hintText,
    required this.onChanged,
    this.value,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: InputDecoration(
        focusColor: AppTheme.primaryColor,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: AppTheme.primaryColor),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: AppTheme.border),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: AppTheme.primaryColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: AppTheme.primaryColor),
        ),
        // alignLabelWithHint: true,
        labelText: hintText,
        // hintText: hintText,
       labelStyle: const TextStyle(fontSize: 14, color: AppTheme.border, fontWeight: FontWeight.normal),

        contentPadding:
            const EdgeInsets.symmetric(horizontal: 6, vertical: 12),
      ),
      validator: validator ??
          (value) {
            if (value == null || value.isEmpty) {
              return "Please select an option";
            }
            return null;
      },
      items: items.map((dynamic item) {
        return DropdownMenuItem<String>(
          value: item,
          child: CustomDynamicText(textKey: item, color: Colors.black),
        );
      }).toList(),
      onChanged: onChanged,
    );
  }

}


