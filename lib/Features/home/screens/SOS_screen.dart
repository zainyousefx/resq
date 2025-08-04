import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../core/constants/colors.dart';
import '../controllers/SOS_controller.dart';



class SosScreen extends StatelessWidget {
  const SosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final SosController controller = Get.put(SosController());

    return Scaffold(
      appBar: AppBar(title: const Text('SOS Assistance')),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator(color: RColors.primary,));
        }

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const Text(
                'Select Emergency Type(s)',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Icon(Iconsax.warning_2),
                  SizedBox(width: 10),
                  Expanded(
                      child: Text(
                          'You can not delete or edit your report after sending it!'))
                ],
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: controller.emergencyTypes.length,
                  itemBuilder: (context, index) {
                    final item = controller.emergencyTypes[index];
                    final isChecked =
                    controller.selectedTypes.contains(item.emergencyType);

                    return Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: CheckboxListTile(
                        value: isChecked,
                        onChanged: (_) =>
                            controller.toggleSelection(item.emergencyType),
                        title: Text(item.emergencyType,
                            style: TextStyle(
                              color: item.emergencyType == 'Safe'
                                  ? Colors.green
                                  : RColors.primary,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            )),
                        subtitle: Text(item.description),
                      ),
                    );
                  },
                ),
              ),
              Obx(() => SwitchListTile(
                  value: controller.isAnonymous.value,
                  onChanged: (val) => controller.isAnonymous.value = val,
                  title: Text(
                    'Send anonymously',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey,
                    ),
                  ),
                  secondary: Icon(Icons.visibility_off, color: Colors.grey[600]),
                  contentPadding: EdgeInsets.zero,
                  activeColor: Colors.green[800],
                  activeTrackColor: Colors.green.withOpacity(0.9)
              )),

              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: controller.selectedTypes.isNotEmpty
                      ? controller.submitSelection
                      : null,
                  icon: const Icon(Icons.send),
                  label: const Text('Send SOS'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              )
            ],
          ),
        );
      }),
    );
  }
}