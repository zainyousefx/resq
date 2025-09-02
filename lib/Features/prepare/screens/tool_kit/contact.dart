import 'package:flutter/material.dart';
import 'package:resqtraining/Features/prepare/screens/tool_kit/widgets/EmergencyCard.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/sizes.dart';

class EmergencyPage extends StatelessWidget {
  const EmergencyPage({super.key});

  // Call function
  Future<void> makePhoneCall(String number) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: number,
    );
    await launchUrl(launchUri);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Emergency Contacts",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: RColors.primary,
      ),
      body: ListView(
        children: [
          SizedBox(height: RSizes.defaultSpace),
          EmergencyCard(
            title: "Police",
            number: "112",
            icon: Icons.local_police,
            color: Colors.blueAccent,
            onCall: makePhoneCall,
          ),
          EmergencyCard(
            title: "Ambulance",
            number: "110",
            icon: Icons.local_hospital,
            color: Colors.green,
            onCall: makePhoneCall,
          ),
          EmergencyCard(
            title: "Fire Department",
            number: "113",
            icon: Icons.local_fire_department,
            color: RColors.primary,
            onCall: makePhoneCall,
          ),
        ],
      ),
    );
  }

}

