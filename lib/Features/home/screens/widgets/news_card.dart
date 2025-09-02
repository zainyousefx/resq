import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:resqtraining/core/utils/helpers/helper_functions.dart';
import '../../../../core/constants/sizes.dart';
import '../../models/news_model.dart';
import 'map_popup.dart';
import 'package:get/get.dart';

class NewsCard extends StatefulWidget {
  final NewsModel news;

  const NewsCard({super.key, required this.news});

  @override
  State<NewsCard> createState() => _NewsCardState();
}

class _NewsCardState extends State<NewsCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1 ,milliseconds: 700), // speed of pulse
    )..repeat(reverse: true); // repeat back and forth
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final style = RHelperFunctions().getMagnitudeStyle(widget.news.mag);
    final String label = style['label'];
    final Color color = style['color'];

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final glowColor = Color.lerp(Colors.black54, color, _controller.value);

        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: glowColor!.withOpacity(0.7),
                blurRadius: 12 + (_controller.value * 5), // pulsing blur
                spreadRadius: 1.5,
              ),
            ],
          ),
          child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Padding(
              padding: const EdgeInsets.all(RSizes.md + 5),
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
                                  horizontal: 16, vertical: 12),
                              decoration: BoxDecoration(
                                color: color.withAlpha((0.01 * 255).round()),
                                borderRadius: BorderRadius.circular(15),
                                border: Border.all(color: color, width: 0.3),
                                boxShadow: [
                                  BoxShadow(
                                    color: color.withAlpha((0.2 * 255).round()),
                                    blurRadius: 0.2,
                                    spreadRadius: 1,
                                  ),
                                ],
                              ),
                              child: RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: 'M  ',
                                      style: TextStyle(
                                        color: color,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13,
                                      ),
                                    ),
                                    TextSpan(
                                      text: widget.news.mag.toStringAsFixed(1),
                                      style: TextStyle(
                                        color: color,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 17,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            // Label container with pulse icon
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey
                                        .withAlpha((0.19 * 255).round()),
                                    blurRadius: 0.2,
                                    spreadRadius: 1,
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.bolt, color: color, size: 22),
                                  const SizedBox(width: 2),
                                  Text(
                                    label,
                                    style: const TextStyle(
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
                                height: MediaQuery.of(Get.context!).size.height *
                                    0.7,
                                decoration: BoxDecoration(
                                  color: Theme.of(Get.context!)
                                      .scaffoldBackgroundColor,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(20),
                                  child: MapScreen(
                                    lat: widget.news.lat,
                                    lon: widget.news.lon,
                                    title: widget.news.title,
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
                    widget.news.place,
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
                          value: widget.news.depth.toStringAsFixed(2),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _InfoContainer(
                          icon: Iconsax.clock,
                          title: "Time",
                          value: widget.news.time,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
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
                      fontSize: 13, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
