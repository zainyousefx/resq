import 'package:flutter/material.dart';
import 'package:resqtraining/Features/auth/screens/signup/privacyPolicy_termsOfUse/widgets/section_content.dart';
import 'package:resqtraining/Features/auth/screens/signup/privacyPolicy_termsOfUse/widgets/section_title.dart';


import '../../../../../core/constants/colors.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Privacy Policy"),
        backgroundColor: RColors.primary,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: const [
          SectionTitle("Introduction"),
          SectionContent(
            "This application is designed to help users during natural disasters, "
                "particularly earthquakes. We respect your privacy and are committed to protecting your data.",
          ),

          SectionTitle("Data Collection"),
          SectionContent(
            "We collect only the information necessary to provide app functionality. "
                "This may include your email and password for account creation or login. "
                "We may access your device location to provide real-time alerts, show nearby shelters, hospitals, schools, "
                "and guide you through safe evacuation routes. "
                "The app may request access to flashlight, alarm, and phone calls strictly for emergency purposes.",
          ),

          SectionTitle("Data Usage"),
          SectionContent(
            "Information you provide is used solely to improve your safety during emergencies. "
                "Email and account details manage your account preferences. "
                "Location data is used for emergency notifications, maps, and navigation. "
                "The app may send alerts based on earthquake intensity thresholds you set. "
                "We do not sell or share personal information with third parties.",
          ),

          SectionTitle("Data Sharing"),
          SectionContent(
            "We do not share your personal information with external organizations. "
                "Emergency contact features and location-based services are used locally on your device to provide immediate assistance.",
          ),

          SectionTitle("User Rights"),
          SectionContent(
            "You have full control over your data. You can choose not to grant permissions such as location, phone access, flashlight usage. "
                "However, some app features may be limited if permissions are denied.",
          ),

          SectionTitle("Cookies & Analytics"),
          SectionContent(
            "The app may use anonymous analytics to improve performance and user experience. "
                "No personally identifiable information is tracked through these tools.",
          ),

          SectionTitle("Security"),
          SectionContent(
            "We implement strict measures to protect your data. "
                "Passwords are securely encrypted, and sensitive information, including location, is transmitted over secure connections.",
          ),

          SectionTitle("Updates"),
          SectionContent(
            "We may update this Privacy Policy periodically. Changes will be reflected directly in the application.",
          ),

          SectionTitle("Contact Us"),
          SectionContent(
            "If you have questions or concerns regarding this Privacy Policy, please contact our support team.",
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
