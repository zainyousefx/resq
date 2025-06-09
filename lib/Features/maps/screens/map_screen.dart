import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:resqtraining/Features/home/screens/widgets/home_appbar.dart';
import '../../../core/common/widgets/custom_shapes/Containers/primary_header_container.dart';
import '../../../core/constants/sizes.dart';
import '../controllers/map_controller.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MapControllerr());

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// AppBar
            const RPrimaryHeaderContainer(
              child: Column(
                children: [
                  RHomeAppbar(title: 'Find Nearest Places', subtitle: 'Maps And Locations', icon: Iconsax.routing,),
                  SizedBox(height: RSizes.spaceBtwSections),
                ],
              ),
            ),

            /// Map section
            Obx(
                  () => SizedBox(
                height: MediaQuery.of(context).size.height * 0.9,
                child: FlutterMap(
                  options: MapOptions(
                    initialCenter: controller.center.value,
                    initialZoom: 13,
                  ),
                  children: [
                    // New syntax in v6+
                    TileLayer(
                      urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.example.resqtraining',
                    ),
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: controller.center.value,
                          width: 40,
                          height: 40,
                          child: const Icon(
                            Icons.location_pin,
                            color: Colors.red,
                            size: 40,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
