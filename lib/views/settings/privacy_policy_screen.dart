import 'package:astroyoni/data/common/app_bar/additional_app_bar.dart';
import 'package:astroyoni/data/common/custom_text.dart';
import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AdditionalAppBar(
        title: 'Privacy Policy',
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CustomText(
                textKey: "Effective Date: June 2023",
                color: Colors.grey,
                fontSize: 12,
              ),
              const SizedBox(height: 20),
              const CustomText(
                textKey: "Your Privacy Matters",
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: Color(0xFFB84318),
              ),
              const SizedBox(height: 10),
              _buildSectionTitle("1. Information We Collect"),
              _buildParagraph(
                  "We collect personal information including your name, birth details, contact information, and payment details to provide personalized astrological services."),
              
              _buildSectionTitle("2. How We Use Your Information"),
              _buildParagraph(
                  "Your information is used to: \n- Generate accurate horoscopes\n- Provide personalized consultations\n- Process payments\n- Improve our services"),
              
              _buildSectionTitle("3. Data Security"),
              _buildParagraph(
                  "We implement industry-standard security measures to protect your data. However, no electronic transmission is 100% secure."),
              
              _buildSectionTitle("4. Third-Party Sharing"),
              _buildParagraph(
                  "We do not sell your data. We may share information with: \n- Payment processors for transactions\n- Astrologers providing services\n- When required by law"),
              
              _buildSectionTitle("5. Your Rights"),
              _buildParagraph(
                  "You can request access, correction, or deletion of your personal data by contacting us at privacy@astroyoni.com."),
              
              _buildSectionTitle("6. Children's Privacy"),
              _buildParagraph(
                  "Our services are not directed to children under 13. We do not knowingly collect data from children."),
              
              _buildSectionTitle("7. Changes to Policy"),
              _buildParagraph(
                  "We may update this policy. Continued use after changes constitutes acceptance of the new policy."),
              
              const SizedBox(height: 30),
              const CustomText(
                textKey: "For any privacy concerns, please contact our Data Protection Officer at dpo@astroyoni.com",
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 8),
      child: CustomText(
        textKey: text,
        fontWeight: FontWeight.bold,
        fontSize: 16,
      ),
    );
  }

  Widget _buildParagraph(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: CustomText(
        textKey: text,
        fontSize: 14,
      ),
    );
  }
}