import 'package:flutter/material.dart';
import 'package:resqtraining/Features/auth/screens/signup/privacyPolicy_termsOfUse/widgets/section_content.dart';
import 'package:resqtraining/Features/auth/screens/signup/privacyPolicy_termsOfUse/widgets/section_title.dart';
import '../../../../../core/constants/colors.dart';

class TermsOfUsePage extends StatelessWidget {
  const TermsOfUsePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Terms of Use"),
        backgroundColor: RColors.primary,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          SectionTitle("Acceptance of Terms"),
          SectionContent(
            "By using this application, you agree to comply with these Terms of Use. "
                "If you do not agree, please do not use the app.",
          ),

          SectionTitle("Eligibility"),
          SectionContent(
            "Users must be at least 13 years old or of legal age in their country. "
                "By creating an account, you confirm that you meet this requirement.",
          ),

          SectionTitle("Account Responsibility"),
          SectionContent(
            "Users are responsible for maintaining the confidentiality of their account credentials, "
                "including email and password. Any activity under your account is your responsibility.",
          ),

          SectionTitle("Prohibited Activities"),
          SectionContent(
            "You may not use the app for illegal purposes, attempt to modify the app, or share access with unauthorized parties. "
                "Misuse of emergency tools, notifications, or location services is prohibited.",
          ),

          SectionTitle("Emergency Features Disclaimer"),
          SectionContent(
            "The app provides access to nearby shelters, hospitals, schools, evacuation routes, and emergency tools such as flashlight, alarm, and direct calls. "
                "While the app aims to enhance your safety, it does not replace official emergency services. "
                "Users are responsible for following local safety instructions.",
          ),

          SectionTitle("Safety Tips & Notifications"),
          SectionContent(
            "The app offers guidance before, during, and after an earthquake. "
                "Users may receive alerts based on earthquake intensity thresholds they set. "
                "Following these tips is strongly recommended, but safety cannot be guaranteed.",
          ),

          SectionTitle("Content and Intellectual Property"),
          SectionContent(
            "All content, including text, images, icons, and maps, is owned by the app creators or used with permission. "
                "Unauthorized copying or distribution is prohibited.",
          ),

          SectionTitle("Limitation of Liability"),
          SectionContent(
            "The app is provided as-is. The creators are not responsible for any damages, injuries, or losses "
                "arising from the use of the app or reliance on its information.",
          ),

          SectionTitle("Changes to Terms"),
          SectionContent(
            "These Terms of Use may be updated periodically. Continued use of the app constitutes acceptance of the changes.",
          ),

          SectionTitle("Contact Information"),
          SectionContent(
            "For questions regarding these terms, please contact our support team.",
          ),

          SizedBox(height: 30),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: RColors.primary,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text(
            "Accept",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}


