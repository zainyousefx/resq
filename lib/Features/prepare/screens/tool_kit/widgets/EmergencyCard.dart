import 'package:flutter/material.dart';

class EmergencyCard extends StatelessWidget {
  final String title;
  final String number;
  final IconData icon;
  final Color color;
  final Future<void> Function(String) onCall;

  const EmergencyCard({
    super.key,
    required this.title,
    required this.number,
    required this.icon,
    required this.color,
    required this.onCall,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.2),
          child: Icon(icon, color: color, size: 26),
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        subtitle: Text("Call: $number"),
        trailing: Icon(Icons.call, color: color, size: 28),
        onTap: () async {
          await onCall(number); //  Call on tap
        },
      ),
    );
  }
}
