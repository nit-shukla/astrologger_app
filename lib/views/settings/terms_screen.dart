// import 'package:astroyoni/data/common/app_bar/additional_app_bar.dart';
// import 'package:astroyoni/data/common/custom_text.dart';
// import 'package:flutter/material.dart';
//
// class TermsAndConditionsScreen extends StatelessWidget {
//   const TermsAndConditionsScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const AdditionalAppBar(
//         title: 'Terms & Conditions',
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const CustomText(
//                 textKey: "Last Updated: August 2025",
//                 color: Colors.grey,
//                 fontSize: 12,
//               ),
//               const SizedBox(height: 20),
//               const CustomText(
//                 textKey: "Welcome to Astroyoni!",
//                 fontWeight: FontWeight.bold,
//                 fontSize: 18,
//                 color: Color(0xFFB84318),
//               ),
//               const SizedBox(height: 10),
//               _buildSectionTitle("1. Acceptance of Terms"),
//               _buildParagraph(
//                   "By accessing or using Astroyoni, you agree to be bound by these Terms. If you disagree, please refrain from using our services."),
//
//               _buildSectionTitle("2. Services Offered"),
//               _buildParagraph(
//                   "Astroyoni provides astrology consultations, horoscope predictions, and related spiritual services through qualified astrologers."),
//
//               _buildSectionTitle("3. User Responsibilities"),
//               _buildParagraph(
//                   "You must provide accurate information and not use our services for illegal purposes. All consultations are for guidance only."),
//
//               _buildSectionTitle("4. Payments & Refunds"),
//               _buildParagraph(
//                   "All payments for services are final. Refunds may be considered only in exceptional circumstances at our discretion."),
//
//               _buildSectionTitle("5. Limitation of Liability"),
//               _buildParagraph(
//                   "Astroyoni is not liable for any decisions made based on our predictions. Use your discretion when acting on any astrological advice."),
//
//               _buildSectionTitle("6. Modifications"),
//               _buildParagraph(
//                   "We may modify these terms at any time. Continued use after changes constitutes acceptance of the new terms."),
//
//               const SizedBox(height: 30),
//               const CustomText(
//                 textKey: "By using Astroyoni, you acknowledge that you have read, understood, and agree to these Terms and Conditions.",
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSectionTitle(String text) {
//     return Padding(
//       padding: const EdgeInsets.only(top: 16, bottom: 8),
//       child: CustomText(
//         textKey: text,
//         fontWeight: FontWeight.bold,
//         fontSize: 16,
//       ),
//     );
//   }
//
//   Widget _buildParagraph(String text) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: CustomText(
//         textKey: text,
//         fontSize: 14,
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class TermsAndConditionsScreen extends StatelessWidget {
  final String url;
  final String title;

  const TermsAndConditionsScreen({
    super.key,
    required this.url,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final WebViewController controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(url));

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: WebViewWidget(controller: controller),
    );
  }
}
