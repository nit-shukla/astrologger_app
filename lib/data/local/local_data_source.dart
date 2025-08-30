

import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:shared_preferences/shared_preferences.dart';


class LocalDataSource {
  
  static Future<void> saveUserToken({required String token}) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString("token", token);
  }

static List<String> languages = [
  'English',
  'Hindi',
  'Tamil',
  'Telugu',
  'Kannada',
  'Malayalam',
  'Marathi',
  'Gujarati',
  'Punjabi',
  'Bengali',
  'Urdu',
  'Oriya',
  'Assamese',
  'Nepali',
  'Sanskrit',
];





  static Future<void> saveUserBalance({required String balance}) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString("balance", balance  );
  }

  static Future<String?> getUserToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");
    print("token is $token"); 
    return token;
  }

   static Future<String?> getUserBalance() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? balance = prefs.getString("balance");
    return balance;
  }


  static Future<void> clearUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.clear();
  }


 
static final List<Color> colors = [
  Colors.lightBlue,
  Colors.green,
  Colors.red,
  Colors.blue,
  Colors.indigo,
  Colors.orange,
  Colors.purple,
  Colors.pink,
  Colors.cyan,
  Colors.teal,
  Colors.amber,
  Colors.indigo,
  Colors.lime,
  Colors.deepPurple,
  Colors.deepOrange,
  Colors.lightBlue,
  Colors.lightGreen,
  Colors.brown,
  Colors.blueGrey,
  Colors.yellow,
  Colors.deepOrangeAccent,
  Colors.lightGreenAccent,
  Colors.cyanAccent,
  Colors.tealAccent,
  Colors.purpleAccent,
  Colors.orangeAccent,
];






final List<ExpertiseData> expertiseList = [
  ExpertiseData(expertise: "Love", icon: Iconsax.heart),
  ExpertiseData(expertise: "Education", icon: Iconsax.book),
  ExpertiseData(expertise: "Career", icon: Iconsax.briefcase),
  ExpertiseData(expertise: "Marriage", icon: Iconsax.ranking), // No direct ring icon, can replace
  ExpertiseData(expertise: "Health", icon: Iconsax.health),
  ExpertiseData(expertise: "Wealth", icon: Iconsax.money_4),
  ExpertiseData(expertise: "Finance", icon: Iconsax.wallet_2),
  ExpertiseData(expertise: "Business", icon: Iconsax.shop),
  ExpertiseData(expertise: "Legal", icon: Iconsax.scan),
  ExpertiseData(expertise: "Remedies", icon: Iconsax.medal), // Placeholder icon
  ExpertiseData(expertise: "Kids", icon: Iconsax.people),
  ExpertiseData(expertise: "Parent", icon: Iconsax.user),
];
}

class ExpertiseData {
  final String expertise;
  final IconData icon;

  ExpertiseData({
    required this.expertise,
    required this.icon,
  });
}