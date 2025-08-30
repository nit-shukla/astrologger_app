import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/material.dart';

enum FieldType {
  email,
  mobile,
  shortName,
  defaultType,
  password,
  hours,
  pincode,
  numberFormat
}

class CustomTextField extends StatefulWidget {
  final String title;
  final String? hintText;
  final TextEditingController? controller;
  final int maxLength;
  final TextInputType keyboardType;
  final bool readOnly;
  final int maxLine;
  final bool counterText;
  final FieldType fieldType;
  final VoidCallback? onTap;
  final bool obscureText;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final double radius;
  final Function(String)? onChange;
  final InkWell? iconButton;
  final Color textColor;
  final double contentPadding;
  final Color fillColor;
  final bool isValidate; // Added this parameter

  const CustomTextField({
    super.key,
    this.title = '',
    this.hintText,
    this.controller,
    this.maxLine = 1,
    this.maxLength = 100000,
    this.counterText = false,
    this.keyboardType = TextInputType.text,
    this.readOnly = false,
    this.onChange,
    this.fieldType = FieldType.defaultType,
    this.iconButton,
    this.prefixIcon,
    this.fillColor = Colors.transparent,
    this.suffixIcon,
    this.onTap,
    this.obscureText = false,
    this.radius = 6,
    this.contentPadding = 6,
    this.textColor = Colors.black,
    this.isValidate = true, // Default is true
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    OutlineInputBorder border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(widget.radius),
      borderSide: const BorderSide(color: AppTheme.border, width: 1.0),
    );

    String? _validator(String? value) {
      if (!widget.isValidate) return null; // If validation is disabled, return null

      if (value == null || value.isEmpty) {
        return 'Please enter valid ${widget.title}';
      }

      switch (widget.fieldType) {
        case FieldType.email:
          RegExp emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
          if (!emailRegex.hasMatch(value)) {
            return 'Please enter a valid email address';
          }
          break;
        case FieldType.mobile:
          if (value.length < 10 || !RegExp(r'^\d+$').hasMatch(value)) {
            return 'Mobile number must be at least 10 digits and contain only numbers';
          }
          break;
        case FieldType.shortName:
          if (value.length > 10) {
            return 'Short name must be less than 10 characters';
          }
          break;
        case FieldType.numberFormat:
          if (!RegExp(r'^\d+$').hasMatch(value)) {
            return 'Please enter a valid ${widget.title}';
          }
          break;
        case FieldType.hours:
          final int? hour = int.tryParse(value);
          if (hour == null || hour < 0 || hour > 24) {
            return 'Please enter a valid hour between 0 and 24';
          }
          break;
        case FieldType.pincode:
          if (value.length < 4) {
            return 'Please enter a valid pincode (must be 4 digits)';
          }
          break;
        case FieldType.password:
          if (value.length < 8) {
            return 'Password must be at least 8 characters long';
          }
          break;
        case FieldType.defaultType:
          break;
      }

      return null;
    }

    return Container(
      margin: const EdgeInsets.only(top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            cursorColor: AppTheme.primaryColor,
            maxLines: widget.maxLine,
            validator: widget.isValidate ? _validator : null, // Apply validator conditionally
            onTap: widget.onTap,
            textAlignVertical: TextAlignVertical.center,
            keyboardType: widget.keyboardType,
            readOnly: widget.readOnly,
            controller: widget.controller,
            maxLength: widget.maxLength,
            onChanged: widget.onChange,
            style: TextStyle(
              color: widget.textColor,
              fontSize: 18,
            ),
            obscureText: widget.obscureText,
            decoration: InputDecoration(
              fillColor: widget.fillColor,
              filled: true,
              // border: OutlineInputBorder(
              //   borderRadius: BorderRadius.circular(widget.radius),
              // ),
              border: const UnderlineInputBorder(),
              enabledBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppTheme.border)),
               focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: AppTheme.primaryColor)),
              prefixIcon: widget.prefixIcon,
              suffixIcon: widget.suffixIcon,
              // contentPadding:
              //     EdgeInsets.symmetric(vertical: widget.contentPadding, horizontal: 10.0),
              // enabledBorder: border,
              // focusedBorder: border.copyWith(
              //   borderRadius: BorderRadius.circular(widget.radius),
              //   borderSide: const BorderSide(color: AppTheme.primaryColor, width: 1.5),
              // ),
              hintStyle: const TextStyle(fontSize: 16, color: AppTheme.border, fontWeight: FontWeight.normal),
              // disabledBorder: border,
              counterText: widget.counterText ? null : '',
              hintText: widget.hintText ?? '',
            ),
          ),
        ],
      ),
    );
  }
}
