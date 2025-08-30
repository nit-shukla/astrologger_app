import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:m_toast/m_toast.dart';

class Utils {
  String formatDateTime(String rawDateTime) {
    final DateTime dt = DateTime.parse(rawDateTime);
    final DateFormat formatter = DateFormat('dd MMM yyyy hh:mm a');
    return formatter.format(dt);
  }

  static String formatDOB(String? rawDate) {
    if (rawDate == null || rawDate.isEmpty) return '';
    try {
      final date = DateTime.parse(rawDate);
      return DateFormat('dd MMMM yyyy').format(date); // e.g., 01 January 1990
    } catch (e) {
      return '';
    }
  }

  static void showToast(String message, {bool isSuccess = true}) {
    // // ShowMToast toast = ShowMToast(Get.context!);
    // if(isSuccess){
    //   // toast.successToast(message: message , alignment: Alignment.bottomCenter);
    // }else{
    //   // toast.errorToast(message: message , alignment: Alignment.bottomCenter);
    // }
    if (isSuccess) {
      Get.snackbar(
        "Success",
        message,
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        borderRadius: 12,
        margin: const EdgeInsets.all(12),
        duration: const Duration(seconds: 2),
        icon: const Icon(Icons.check_circle, color: Colors.white),
        shouldIconPulse: true,
      );
    } else {
      Get.snackbar(
        "Failure",
        message,
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        borderRadius: 12,
        margin: const EdgeInsets.all(12),
        duration: const Duration(seconds: 2),
        icon: const Icon(Icons.error, color: Colors.white),
        shouldIconPulse: true,
      );
    }
  }

  static String getTimeOnly({required String? value, bool is24Hour = false}) {
    if (value == null || value.isEmpty) return '';
    try {
      DateTime parsedDateTime = DateTime.parse(value);
      DateTime localDateTime = parsedDateTime.toLocal();
      String format = is24Hour ? 'HH:mm' : 'hh:mm a';
      return DateFormat(format).format(localDateTime);
    } catch (e) {
      return '';
    }
  }

  static void showErrorToast() {
    // ShowMToast toast = ShowMToast(Get.context!);
    // toast.errorToast(
    //     message: 'Something went wrong!', alignment: Alignment.bottomCenter);
    Get.snackbar(
        "Error",
        "Somthing went wrong!",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        borderRadius: 12,
        margin: const EdgeInsets.all(12),
        duration: const Duration(seconds: 2),
        icon: const Icon(Icons.error, color: Colors.white),
        shouldIconPulse: true,
      );
  }

  static String getTotalDateTime({value}) {
    if (value == null || value == '') return '';
    String dateTimeString = value;
    DateTime parsedDateTime = DateTime.parse(dateTimeString);
    DateTime localDateTime = parsedDateTime.toLocal();
    String formattedDateTime =
        DateFormat("yyyy-MM-dd hh:mm:ss a").format(localDateTime);
    return formattedDateTime;
  }

  static String timeAgo(DateTime d) {
    Duration diff = DateTime.now().difference(d);
    if (diff.inDays > 365) {
      return "${(diff.inDays / 365).floor()} ${(diff.inDays / 365).floor() == 1 ? "year" : "years"} ago";
    }
    if (diff.inDays > 30) {
      return "${(diff.inDays / 30).floor()} ${(diff.inDays / 30).floor() == 1 ? "month" : "months"} ago";
    }
    if (diff.inDays > 7) {
      return "${(diff.inDays / 7).floor()} ${(diff.inDays / 7).floor() == 1 ? "week" : "weeks"} ago";
    }
    if (diff.inDays > 0) {
      return "${diff.inDays} ${diff.inDays == 1 ? "day" : "days"} ago";
    }
    if (diff.inHours > 0) {
      return "${diff.inHours} ${diff.inHours == 1 ? "hour" : "hours"} ago";
    }
    if (diff.inMinutes > 0) {
      return "${diff.inMinutes} ${diff.inMinutes == 1 ? "minute" : "minutes"} ago";
    }
    return "just now";
  }

  static String getDateTimeInFormOfDDMMYY({dateTimeValue}) {
    if (dateTimeValue == "" || dateTimeValue == null) {
      return "";
    }
    String dateTime = dateTimeValue.toString();
    DateTime parsedDate = DateTime.parse(dateTime);
    DateFormat formatter = DateFormat('MMM d, yyyy');
    String formattedDate = formatter.format(parsedDate);
    return formattedDate;
  }

  static printData(String data) {
    print("Data Print : $data");
  }
}
