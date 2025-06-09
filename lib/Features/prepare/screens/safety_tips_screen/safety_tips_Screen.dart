import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:resqtraining/core/common/widgets/custom_shapes/buttons/arrow_icon.dart';

import '../../../../core/common/widgets/appbar/appbar.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/constants/sizes.dart';
import '../../controllers/safety_tips_controller.dart';

import 'safety_tips_details_screen.dart';

class SafetyTipsView extends StatelessWidget {
  final SafetyTipsController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const RAppBar(
        title: Text("Safety Tips"),
        showBackArrow: true,
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: RColors.primary),
          );
        }
        if (controller.safetyModules.isEmpty) {
          return const Center(child: Text("No safety tips found."));
        }
        return ListView.builder(
          itemCount: controller.safetyModules.length,
          itemBuilder: (context, index) {
            final module = controller.safetyModules[index];
            return Card(
              margin: const EdgeInsets.all(RSizes.sm),
              child: InkWell(
                onTap: () {
                  // Navigate and pass entire module object
                  Get.to(() => SafetyTipDetailView(module: module));
                },
                child: Padding(
                  padding: const EdgeInsets.all(RSizes.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// phase Title
                      Text(
                        module.phase,
                        style: const TextStyle(
                            fontSize: RSizes.fontSizeLg,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: RSizes.spaceBtwItems),

                      /// show image
                      if (module.image.isNotEmpty)
                        ClipRRect(
                          borderRadius:
                              BorderRadius.circular(RSizes.borderRadiusMd),
                          child: Image.network(
                            "$imagesAPI${module.image}",
                            height: RSizes.imageCarouselHeight,
                            width: double.infinity,
                            fit: BoxFit.fill,
                            errorBuilder: (context, error, stackTrace) =>
                                const Icon(Icons.broken_image),
                          ),
                        ),
                      const SizedBox(height: RSizes.spaceBtwItems),

                      /// about
                      Text(
                        module.about,
                        style: const TextStyle(
                          fontSize: RSizes.fontSizeMd,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      /// description
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: Text(
                          module.description,
                          style: const TextStyle(
                              fontSize: RSizes.fontSizeSm,
                              color: RColors.textSecondary),
                        ),
                        trailing: const ArrowIconButton()
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
