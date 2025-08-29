import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../../../core/constants/colors.dart';
import '../controllers/audit_controller.dart';

class AuditScreen extends StatelessWidget {
  const AuditScreen({super.key});

  String formatDate(String isoDate) {
    final dateTime = DateTime.parse(isoDate);
    return DateFormat('yyyy-MM-dd • HH:mm').format(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    final AuditController controller = Get.find();

    // Trigger API call when screen opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.fetchAudits();
    });

    return Scaffold(
      appBar: AppBar(title: const Text('My Audits')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator(color: RColors.primary,));
        }

        if (controller.audits.isEmpty) {
          return const Center(child: Text('No audits found.'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: controller.audits.length,
          itemBuilder: (context, index) {
            final audit = controller.audits[index];
            return Card(
              elevation: 3,
              margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
              child: ListTile(
                title: Text(
                  audit['action'] ?? 'Unknown Action',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Date: ${formatDate(audit['created_at'])}'),
                    Text('IP: ${audit['ip_address'] ?? 'N/A'}'),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
