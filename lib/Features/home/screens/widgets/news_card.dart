import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:resqtraining/core/utils/helpers/helper_functions.dart';
import '../../../../core/constants/sizes.dart';
import '../../models/news_model.dart';
import 'map_popup.dart';
import 'package:get/get.dart';

class NewsCard extends StatelessWidget {
  final NewsModel news;

  const NewsCard({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    final style = RHelperFunctions().getMagnitudeStyle(news.mag);
    final String label = style['label'];
    final Color color = style['color'];

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(RSizes.md+5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top row: Magnitude + Label + Map button
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left part: Magnitude + Label
                Expanded(
                  child: Row(
                    children: [
                      // Magnitude container
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: color.withAlpha((0.01 * 255).round()),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: color.withAlpha((0.3 * 255).round()),
                              blurRadius: 0.2,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: Text(
                          'M ${news.mag}',
                          style: TextStyle(
                              color: color, fontWeight: FontWeight.w600),
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Label container with pulse icon
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withAlpha((0.19 * 255).round()),
                              blurRadius: 0.2,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.bolt, color: color, size: 18),
                            const SizedBox(width: 2),
                            Text(
                              label,
                              style: TextStyle(
                                  fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                // Map button
                GestureDetector(
                  onTap: () {
                    Get.dialog(
                      Dialog(
                        insetPadding: const EdgeInsets.all(16),
                        backgroundColor: Colors.transparent,
                        child: Container(
                          height:
                          MediaQuery.of(Get.context!).size.height * 0.7,
                          decoration: BoxDecoration(
                            color: Theme.of(Get.context!).scaffoldBackgroundColor,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: MapScreen(
                              lat: news.lat,
                              lon: news.lon,
                              title: news.title,
                            ),
                          ),
                        ),
                      ),
                      barrierDismissible: true,
                    );
                  },

                    child: Icon(Iconsax.map_1, size: RSizes.iconLg),

                ),
              ],
            ),

            const SizedBox(height: RSizes.md),

            // Place text
            Text(
              news.place,
              style: Theme.of(context).textTheme.headlineSmall,
            ),

            const SizedBox(height: RSizes.defaultSpace),

            // Row with Depth + Time containers
            Row(
              children: [
                Expanded(
                  child: _InfoContainer(
                    icon: Iconsax.layer,
                    title: "Depth",
                    value: news.depth.toStringAsFixed(2),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _InfoContainer(
                    icon: Iconsax.clock,
                    title: "Time",
                    value: news.time,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// Reusable container widget for info
class _InfoContainer extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoContainer({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 70),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.withAlpha((0.15 * 255).round()),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: RSizes.iconSm),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,

                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 13,
                      fontWeight: FontWeight.bold
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
