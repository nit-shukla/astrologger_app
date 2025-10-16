import 'package:astroyoni/data/common/app_bar/additional_app_bar.dart';
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:astroyoni/data/common/images/custom_image.dart';
import 'package:astroyoni/data/common/sized_box.dart';
import 'package:astroyoni/views/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AdditionalAppBar(
        title: 'Support',
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomText(
                textKey: "We're here to help!",
                fontWeight: FontWeight.w500,
                fontSize: 18,
                color: Color(0xFFB84318),
              ),
              const SizedBox(height: 20),

              // Updated FAQ Section
              _buildSectionTitle("Frequently Asked Questions"),
              _buildFAQItem(
                "What services does this astrology app offer?",
                "Currently, our app offers live astrologer consultations, where you can chat or talk directly with experienced astrologers for personalized guidance. "
                "In future updates, we plan to introduce features like daily horoscopes, kundli (birth chart) generation, compatibility reports, and more.",
              ),
              _buildFAQItem(
                "Can I talk to a live astrologer?",
                "Yes! You can chat or call with live astrologers through the app based on your chosen service and availability.",
              ),
              _buildFAQItem(
                "How do I recharge or buy credits for consultations?",
                "Go to the “Wallet” or “Recharge” section in the app, choose your plan, and make a payment using UPI, debit/credit card, or other methods.",
              ),
              _buildFAQItem(
                "Can I trust the astrologers on the app?",
                "All our astrologers go through a rigorous verification process. You can also view their ratings and reviews from other users.",
              ),
              _buildFAQItem(
                "Is my personal information safe?",
                "Yes. We prioritize user privacy and data security. Your personal details are never shared without your permission.",
              ),

              const SizedBox(height: 20),

              // Contact Options - only Email
              _buildSectionTitle("Contact Options"),
              _buildContactOption(
                icon: Icons.email,
                title: "Email Us",
                subtitle: "astroyonipvtltd@gmail.com",
                onTap: () => _launchEmail(),
              ),

              const SizedBox(height: 20),

             // Social Media
_buildSectionTitle("Connect With Us"),
Row(
  children: [
    GestureDetector(
      onTap: () => _launchSocial("facebook"),
      child: const CustomImage(
        height: 35,
        width: 35,
        imageUrl: 'assets/images/Facebook.svg',
      ),
    ),
    width5,
    GestureDetector(
      onTap: () => _launchSocial("instagram"),
      child: const CustomImage(
        height: 35,
        width: 35,
        imageUrl: 'assets/images/instagram.svg',
      ),
    ),
    width5,
    // GestureDetector(
    //   onTap: () => _launchSocial("linkedin"),
    //   child: const CustomImage(
    //     height: 35,
    //     width: 35,
    //     imageUrl: 'assets/images/linkedin.svg',
    //   ),
    // ),
    // width5,
    GestureDetector(
      onTap: () => _launchSocial("youtube"),
      child: const CustomImage(
        height: 35,
        width: 35,
        imageUrl: 'assets/images/youtube.svg',
      ),
    ),
  ],
),

              const SizedBox(height: 30),
              const Center(
                child: CustomText(
                  textKey: "We typically respond within 24 hours",
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: CustomText(
        textKey: text,
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildFAQItem(String question, String answer) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: ExpansionTile(
        title: CustomText(
          textKey: question,
          fontWeight: FontWeight.w500,
        ),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: CustomText(
              textKey: answer,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppTheme.primaryColor),
      title: CustomText(textKey: title, fontWeight: FontWeight.w500),
      subtitle: CustomText(textKey: subtitle, fontSize: 12),
      onTap: onTap,
    );
  }

  Widget _buildSocialIcon(IconData icon, VoidCallback onTap) {
    return IconButton(
      icon: Icon(icon, size: 30, color: AppTheme.primaryColor),
      onPressed: onTap,
    );
  }

  Future<void> _launchEmail() async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: 'support@astroyoni.com',
      queryParameters: {'subject': 'Astroyoni Support'},
    );
    if (await canLaunchUrl(emailLaunchUri)) {
      await launchUrl(emailLaunchUri);
    }
  }

  Future<void> _launchSocial(String platform) async {
  String url = '';
  switch (platform) {
    case 'facebook':
      url = 'https://www.facebook.com/profile.php?id=61579440725605';
      break;
    case 'instagram':
      url = 'https://www.instagram.com/astroyoni_app/';
      break;
    case 'linkedin':
      url = 'https://www.instagram.com/astroyoni_app/'; // abhi linkedin ka insta link hi diya hai
      break;
    case 'youtube':
      url = 'https://www.youtube.com/@astroyoni_app';
      break;
  }

  final Uri uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  } else {
    throw Exception('Could not launch $url');
  }
}

}
