import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/sizes.dart';
import '../controllers/user_report_controller.dart';
import 'SOS_screen.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

// helper for time ago
  String formatTimeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final diff = now.difference(dateTime);

    if (diff.inMinutes < 60) return "${diff.inMinutes}m ago";
    if (diff.inHours < 24) return "${diff.inHours}h ago";
    if (diff.inDays < 7) return "${diff.inDays}d ago";
    return formatDateMDY(dateTime);
  }

  String formatDateMDY(DateTime dt) {
    dt = dt.toLocal();
    final m = dt.month;
    final d = dt.day;
    final y = dt.year;
    return "$m/$d/$y";
  }

  String formatDateTimeMDY(DateTime dt) {
    dt = dt.toLocal();
    final m = dt.month;
    final d = dt.day;
    final y = dt.year;
    final h24 = dt.hour;
    final h12 = (h24 % 12 == 0) ? 12 : (h24 % 12);
    final mm = dt.minute.toString().padLeft(2, '0');
    final ampm = h24 < 12 ? 'AM' : 'PM';
    return "$m/$d/$y • $h12:$mm $ampm";
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'resolved':
        return Colors.green;
      case 'acknowledged':
        return Colors.blue;
      case 'pending':
      default:
        return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    final ReportsController controller = Get.find();

    return Scaffold(
      appBar: AppBar(title: const Text("My Reports")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: RColors.primary),
          );
        }

        if (controller.reports.isEmpty) {
          return const Center(child: Text("No reports submitted yet."));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.reports.length,
          itemBuilder: (context, index) {
            final report = controller.reports[index];
            final sentTime = report.sentAt.toLocal();

            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ---- Top Row ----
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: Colors.blue.withAlpha(
                                      (0.2 * 255).round()), // background color
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(
                                  Icons.description,
                                  size: 40,
                                  color: Colors.blue,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Emergency Report",
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      "#${report.id}",
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    if (report.isAnonymous) ...[
                                      const SizedBox(height: 6),
                                      Row(
                                        children: const [
                                          Icon(Icons.visibility_off,
                                              size: 16),
                                          SizedBox(width: 4),
                                          Text(
                                            "Anonymous",
                                            style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ],
                                      ),
                                    ] else ...[
                                      const SizedBox(height: 6),
                                      Row(
                                        children: const [
                                          Icon(Iconsax.user,
                                              size: 16),
                                          SizedBox(width: 4),
                                          Text(
                                            "Identified",
                                            style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: _getStatusColor(report.status)
                                .withAlpha((0.2 * 255).round()),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            report.status.toUpperCase(),
                            style: TextStyle(
                              color: _getStatusColor(report.status),
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: RSizes.spaceBtwItems+2),

                    // ---- Emergency Types ----
                    const Text(
                      "Emergency Types:",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: report.emergencyTypes.map((type) {
                        final icon = emergencyIcons[type]?["icon"] ??
                            emergencyIcons["default"]!["icon"];
                        final color = emergencyIcons[type]?["color"] ??
                            emergencyIcons["default"]!["color"];
                        return Chip(
                          backgroundColor:
                              RColors.grey.withAlpha((0.2 * 255).round()),
                          avatar: Icon(icon, size: 16, color: color),
                          label: Text(type),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),

                    const Divider(),

                    // ---- Footer Row ----
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.access_time,
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              formatTimeAgo(sentTime), // ⬅ custom formatter
                              style: const TextStyle(fontSize: 13),
                            ),
                          ],
                        ),
                        Text(
                          formatDateTimeMDY(sentTime),
                          style: const TextStyle(fontSize: 13),
                        ),
                      ],
                    ),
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
