import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:resqtraining/Features/maps/screens/widgets/map_google_view.dart';
import 'package:resqtraining/Features/maps/screens/widgets/map_tab_bar.dart';

import '../../../core/common/widgets/custom_shapes/Containers/primary_header_container.dart';
import '../../../core/constants/sizes.dart';
import '../../home/screens/widgets/home_appbar.dart';
import '../controllers/map_controller.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final MapControllerr controller = Get.find();

    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: const [
              _MapHeader(),
              Expanded(child: MapGoogleView()),
            ],
          ),
          Positioned(
            top: 95,
            width: MediaQuery.of(context).size.width,
            child: MapTabBar(controller: controller),
          ),

          Positioned(
            top: 140,
            left: 0,
            right: 0,
            child: Obx(() => controller.isLoading.value
                ? const LinearProgressIndicator(
              backgroundColor: Colors.white,
              color: Colors.red,
              minHeight: 3,
            )
                : const SizedBox.shrink()),
          ),
        ],
      ),
    );
  }
}

class _MapHeader extends StatelessWidget {
  const _MapHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const RPrimaryHeaderContainer(
      child: Column(
        children: [
          RHomeAppbar(
            title: 'Find Nearest Places',
            subtitle: 'Maps And Locations',
            icon: Iconsax.routing,
          ),
          SizedBox(height: RSizes.spaceBtwSections * 1.5),
        ],
      ),
    );
  }
}
