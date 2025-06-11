import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:resqtraining/core/common/widgets/appbar/appbar.dart';
import 'package:resqtraining/core/common/widgets/custom_shapes/buttons/arrow_icon.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/sizes.dart';
import '../../controllers/first_aid_controller.dart';
import 'first_aid_details_screen.dart';

class FirstAidListView extends StatelessWidget {
  final controller = Get.put(FirstAidController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const RAppBar(title: Text('First Aid'), showBackArrow: true),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
              child: CircularProgressIndicator(color: RColors.primary));
        }

        return ListView.separated(
          itemCount: controller.firstAidList.length,
          itemBuilder: (_, index) {
            final item = controller.firstAidList[index];
            return ListTile(
              title: Text(
                item.topic,
                style: const TextStyle(
                  fontSize: RSizes.fontSizeMd,
                  fontWeight: FontWeight.bold,
                ),
              ),
              leading:
                  const Icon(Icons.medical_services, color: RColors.primary),
              trailing: const ArrowIconButton(),
              onTap: () => Get.to(() => FirstAidDetailView(item: item)),
            );
          },
          separatorBuilder: (_, __) => const Divider(),
        );
      }),
    );
  }
}
