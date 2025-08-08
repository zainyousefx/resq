import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:resqtraining/core/constants/colors.dart';
import '../../../core/common/widgets/custom_shapes/Containers/primary_header_container.dart';
import '../../../core/connection/fierbase_notifications.dart';
import '../../../core/constants/sizes.dart';
import '../../../core/constants/text_strings.dart';
import '../controllers/news_controller.dart';
import 'SOS_screen.dart';
import 'widgets/home_appbar.dart';
import 'widgets/news_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});


  @override
  Widget build(BuildContext context) {
    final NewsController controller = Get.find();

    return Scaffold(
      body: Obx(() {
        final min = controller.minMagnitude.value;
        final max = controller.maxMagnitude.value;

        return ListView(
          padding: EdgeInsets.zero,
          children: [
            const RPrimaryHeaderContainer(
              child: Column(
                children: [
                  RHomeAppbar(
                    title: RTexts.homeAppbarTitle,
                    subtitle: RTexts.homeAppbarSubTitle,
                    icon: Iconsax.global,
                  ),
                  SizedBox(height: RSizes.spaceBtwSections),
                ],
              ),
            ),

            // Filter
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: RSizes.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Filter by Magnitude: ${min.toStringAsFixed(1)} - ${max.toStringAsFixed(1)}',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(
                    height: RSizes.spaceBtwItems,
                  ),
                  Text(
                    RTexts.sliderSubTitle,
                    style: Theme.of(context).textTheme.bodyMedium,
                  )
                ],
              ),
            ),

            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 15,
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
                overlayShape: const RoundSliderOverlayShape(overlayRadius: 20),
              ),
              child: RangeSlider(
                values: RangeValues(
                  min.clamp(0.0, 9.5),
                  max.clamp(0.0, 9.5),
                ),
                min: 0.0,
                max: 9.5,
                divisions: 19,
                labels: RangeLabels(
                  min.toStringAsFixed(1),
                  max.toStringAsFixed(1),
                ),
                onChanged: (RangeValues values) {
                  controller.updateRange(values.start, values.end);
                },
                activeColor: Theme.of(context).brightness == Brightness.dark
                    ? RColors.white
                    : RColors.black,
                inactiveColor: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white38
                    : Colors.black26,
              ),
            ),

            // Measurement labels under the slider
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: RSizes.md),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('0.0'),
                  Text('2.0'),
                  Text('4.0'),
                  Text('6.0'),
                  Text('8.0'),
                  Text('9.5'),
                ],
              ),
            ),
            const SizedBox(
              height: RSizes.spaceBtwItems,
            ),

            const Divider(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal:  RSizes.md , vertical: RSizes.sm),
              child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Row(
                      children: [
                        Text('Recent Activity',style: Theme.of(context).textTheme.headlineSmall),
                        Text(
                          ' (${controller.filteredList.length})',
                          style: Theme.of(context).textTheme.headlineSmall,
                        )
                      ],
                    ),
                  ),

                  TextButton.icon(
                    onPressed: () {
                      controller.fetchNews();
                    },
                    icon: const Icon(Icons.refresh_rounded, size: RSizes.iconMd,color: RColors.buttonSecondary,),
                    label: Text('Refresh',style: Theme.of(context).textTheme.headlineSmall),
                  )

                ],
              ),
            ),

            // News Cards
            if (controller.isLoading.value)
              const Center(
                  child: Padding(
                padding: EdgeInsets.all(20),
                child: CircularProgressIndicator(color: RColors.primary,),
              )),
            if (!controller.isLoading.value && controller.filteredList.isEmpty)
              const Center(
                  child: Padding(
                padding: EdgeInsets.all(20),
                child: Text("No earthquakes in this range."),
              )),
            if (!controller.isLoading.value)
              ...controller.filteredList
                  .map((news) => NewsCard(news: news))

          ],
        );
      }),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Get.to(() => const SosScreen());
          },
          backgroundColor: RColors.primary,
          child: Icon(Icons.sos,size: RSizes.iconLg),
        ),

    );
  }
}
