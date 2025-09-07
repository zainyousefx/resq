import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:resqtraining/Features/home/screens/reports_screen.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/sizes.dart';
import '../../../core/constants/text_strings.dart';
import '../controllers/SOS_controller.dart';

// Map each emergency type to an icon + color
final Map<String, Map<String, dynamic>> emergencyIcons = {
  "Fire Aftershock": {"icon": Iconsax.danger, "color": Colors.red},
  "Medical Emergency": {"icon": Icons.medical_services_sharp, "color": Colors.blue},
  "Collapsed Building": {"icon": Iconsax.buildings, "color": Colors.orange},
  "Missing Person": {"icon": Iconsax.search_normal, "color": Colors.purple},
  "Safe": {"icon": Icons.shield, "color": Colors.green},
  "Trapped": {"icon": Iconsax.location, "color": Colors.orangeAccent},
  // fallback
  "default": {"icon": Iconsax.warning_2, "color": RColors.primary}
};

class SosScreen extends StatelessWidget {
  const SosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SosController controller = Get.find();

    bool disabledCondition(String type) {
      final selected = controller.selectedTypes;

      // If "Safe" is selected, disable all other options
      if (selected.contains("Safe") && type != "Safe") return true;

      // If another option is selected, disable "Safe"
      if (type == "Safe" && selected.isNotEmpty && !selected.contains("Safe")) {
        return true;
      }
      return false;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency Report'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: ElevatedButton.icon(
              onPressed: () => Get.to(() => const ReportsScreen()),
              icon: const Icon(Iconsax.document, size: 18),
              label: const Text(
                "My Reports",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: RColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(RSizes.buttonRadius),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 10),
              ),
            ),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: RColors.primary),
          );
        }

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const Text(
                'Select all emergency types that apply to your situation',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: RColors.primary.withAlpha((0.4 * 255).round()),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: RColors.primary, width: 0.3),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Iconsax.warning_2),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Important Notice',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 7),
                          Text(RTexts.noticeBody),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // ✅ Emergency type list
              Expanded(
                child: ListView.builder(
                  itemCount: controller.emergencyTypes.length,
                  itemBuilder: (context, index) {
                    final item = controller.emergencyTypes[index];

                    return Obx(() {
                      final isChecked = controller.selectedTypes.contains(item.emergencyType);

                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                (emergencyIcons[item.emergencyType]?["color"] ??
                                    emergencyIcons["default"]!["color"])
                                    .withOpacity(0.15),
                                (emergencyIcons[item.emergencyType]?["color"] ??
                                    emergencyIcons["default"]!["color"])
                                    .withOpacity(0.35),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: CheckboxListTile(
                            value: isChecked,
                            onChanged: disabledCondition(item.emergencyType)
                                ? null
                                : (val) => controller.toggleSelection(item.emergencyType),
                            secondary: Container(
                              width: 50,
                              height: 50,
                              decoration: BoxDecoration(
                                color: (emergencyIcons[item.emergencyType]?["color"] ??
                                    emergencyIcons["default"]!["color"])
                                    .withOpacity(0.15),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                emergencyIcons[item.emergencyType]?["icon"] ??
                                    emergencyIcons["default"]!["icon"],
                                color: emergencyIcons[item.emergencyType]?["color"] ??
                                    emergencyIcons["default"]!["color"],
                                size: 22,
                              ),
                            ),
                            title: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Text(
                                item.emergencyType,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Text(
                                item.description,
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                              ),
                            ),
                          ),
                        ),
                      );
                    });
                  },
                ),
              ),

              // Anonymous switch
              Obx(
                    () => SwitchListTile(
                  value: controller.isAnonymous.value,
                  onChanged: (val) => controller.isAnonymous.value = val,
                  title: const Text(
                    'Send anonymously',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.grey),
                  ),
                  secondary: Icon(Icons.visibility_off, color: Colors.grey[600]),
                  contentPadding: EdgeInsets.zero,
                  activeColor: Colors.green[800],
                  activeTrackColor: Colors.green.withAlpha((0.9 * 255).round()),
                ),
              ),
              const SizedBox(height: 10),

              // Send button
              SizedBox(
                width: double.infinity,
                child: Obx(() {
                  final submitting = controller.isSubmitting.value;

                  return ElevatedButton.icon(
                    onPressed: controller.selectedTypes.isNotEmpty && !submitting
                        ? controller.submitSelection
                        : null,
                    icon: submitting
                        ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                        : const Icon(Icons.send),
                    label: submitting
                        ? const Text("Sending...")
                        : const Text("Send SOS"),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  );
                }),
              ),
            ],
          ),
        );
      }),
    );
  }
}
