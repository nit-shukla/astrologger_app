import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class PhoneNumberWidget extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback ?onTap;
  const PhoneNumberWidget({super.key, required this.controller,  this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 0),
      child: IntlPhoneField(
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.all(8),
          counter: Container(),
          hintText: 'Mobile Number',
         hintStyle: const TextStyle(fontSize: 14, color: AppTheme.border, fontWeight: FontWeight.normal),
          border: OutlineInputBorder(
            borderSide: const BorderSide(color: AppTheme.border),
            borderRadius: BorderRadius.circular(6),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: AppTheme.border),
            borderRadius: BorderRadius.circular(6),
          ),
          disabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: AppTheme.border),
            borderRadius: BorderRadius.circular(6),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: AppTheme.border),
            borderRadius: BorderRadius.circular(6),
          ),
        ),
        onTap: onTap,
        initialCountryCode: 'IN',
        onChanged: (phone) {
          if(phone.number.isEmpty){
            return;
          }else{
            controller.text = phone.number;
          }
        },
      ),
    );
  }
}
