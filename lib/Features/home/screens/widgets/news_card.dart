import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:resqtraining/core/utils/helpers/helper_functions.dart';
import '../../../../core/constants/sizes.dart';
import '../../models/news_model.dart';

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
        padding: const EdgeInsets.all(RSizes.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title + Magnitude + glowing icon row
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        news.title,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: RSizes.sm),
                      Text(
                        'Magnitude: ${news.mag}',
                        style: TextStyle(color: color, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: color.withAlpha((0.01 * 255).round()), // 1% opacity
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: color.withAlpha((0.3 * 255).round()),
                        blurRadius: 0.2,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.trending_up,
                    size: RSizes.iconLg,
                    color: color,
                  ),
                ),
              ],
            ),

            const SizedBox(height: RSizes.defaultSpace),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Iconsax.location, size: RSizes.iconSm, color: Colors.grey),
                    const SizedBox(width: 6),
                    Expanded(child: Text(news.place, style: TextStyle(fontSize: RSizes.fontSizeMd),)),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 25),
                  child: Text('Depth ${news.depth}',style: const TextStyle(fontSize: RSizes.fontSizeSm, color: Colors.grey)),
                ),
              ],
            ),


            const SizedBox(height: RSizes.spaceBtwItems),

            Row(
              children: [
                const Icon(Iconsax.clock, size: RSizes.iconSm, color: Colors.grey),
                const SizedBox(width: 6),
                Text(
                  news.time,
                  style: const TextStyle(fontSize: RSizes.fontSizeSm, color: Colors.grey),
                ),
              ],
            ),

            const SizedBox(height: RSizes.spaceBtwItems),

            const Divider(),

            const SizedBox(height: RSizes.spaceBtwText),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                 Expanded(
                   child: Text(
                    'Coordinates ${news.lat},${news.lon}',
                    style: TextStyle(fontSize: RSizes.fontSizeSm, color: Colors.grey),
                                   ),
                 ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: color.withAlpha((0.01 * 255).round()), // 1% opacity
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
                    label,
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.bold,
                    ),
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
