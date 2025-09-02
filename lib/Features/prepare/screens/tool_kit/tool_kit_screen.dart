import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:resqtraining/Features/prepare/screens/tool_kit/widgets/sectionTitle_toolkit.dart';

import '../../../../core/common/widgets/custom_shapes/buttons/arrow_icon.dart';
import '../../../../core/constants/colors.dart';
import '../../controllers/tool_kit_controller.dart';
import 'contact.dart';

class ToolkitPage extends StatelessWidget {
  const ToolkitPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ToolkitController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("Emergency Kit"),
        backgroundColor: RColors.primary,
        centerTitle: true,
      ),

      body: ListView(
        children: [
          // -----------------  Tools -----------------
          sectionTitle("Tools"),

          // 🔦 Flashlight Switch
          Obx(
                () => SwitchListTile(
              title: const Text("Flashlight",style: TextStyle(fontSize: 17),),
              secondary: const Icon(Icons.flashlight_on, color: RColors.primary),
              value: controller.flashlightOn.value,
              onChanged: (v) => controller.toggleFlashlight(v),
              activeColor: Colors.redAccent,
            ),
          ),

          // 🚨 Alarm Switch
          Obx(
                () => SwitchListTile(
              title: const Text("Alarm",style: TextStyle(fontSize: 17)),
              secondary: const Icon(Icons.warning_amber_rounded, color: RColors.primary),
              value: controller.alarmOn.value,
              onChanged: (v) => controller.toggleAlarm(v),
              activeColor: Colors.redAccent,
            ),
          ),

          const Divider(),

          // -----------------  Contacts -----------------
          sectionTitle("Contacts"),

          ListTile(
            leading: const Icon(Icons.phone_in_talk, color: RColors.primary),
            title: const Text("Emergency Contacts",style: TextStyle(fontSize: 17),),
            trailing: const ArrowIconButton(),
            onTap: () => Get.to(() => const EmergencyPage()),
          ),
        ],
      ),
    );
  }


}
