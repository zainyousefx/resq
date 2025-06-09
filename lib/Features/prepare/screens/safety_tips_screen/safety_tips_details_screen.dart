import 'package:flutter/material.dart';
import 'package:resqtraining/core/constants/sizes.dart';
import '../../../../core/common/widgets/appbar/appbar.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/constants/colors.dart';
import '../../models/safety_tips_model.dart';

class SafetyTipDetailView extends StatelessWidget {
  final SafetyModule module;

  const SafetyTipDetailView({super.key, required this.module});

  @override
  Widget build(BuildContext context) {
    final tips = module.tips;

    return Scaffold(
      appBar: RAppBar(
        title: Text(module.phase),
        showBackArrow: true,
      ),
      body: tips.isEmpty
          ? const Center(child: Text("No tips available"))
          : ListView.builder(
        itemCount: tips.length,
        itemBuilder: (context, index) {
          final tip = tips[index];
          return Card(
            margin: const EdgeInsets.all(RSizes.sm),
            child: Padding(
              padding: const EdgeInsets.all(RSizes.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (tip.image.isNotEmpty)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(RSizes.borderRadiusMd),
                      child: Image.network(
                        "$imagesAPI${tip.image}",
                        height: RSizes.imageCarouselHeight,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.broken_image),
                      ),
                    ),
                  const SizedBox(height: RSizes.spaceBtwItems),

                  /// Title with Info Icon
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const CircleAvatar(
                      radius: 16,
                      backgroundColor: RColors.primary,
                      child: Icon(Icons.info, size: RSizes.iconSm, color: Colors.white),
                    ),
                    title: Text(
                      tip.title,
                      style: const TextStyle(
                        fontSize: RSizes.fontSizeMd,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: RSizes.spaceBtwItems),

                  /// Description (optional)
                  if (tip.description != null && tip.description!.isNotEmpty)
                    Text(
                      tip.description!,
                      style: const TextStyle(
                        fontSize: RSizes.fontSizeSm,
                        color: RColors.textSecondary,
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
