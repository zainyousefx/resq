import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:iconsax/iconsax.dart';
import '../../../core/common/widgets/custom_shapes/Containers/primary_header_container.dart';
import '../../../core/constants/sizes.dart';
import '../../home/screens/widgets/home_appbar.dart';

class MapControllerr extends GetxController {
  final Rx<CameraPosition> initialCameraPosition = const CameraPosition(
    target: LatLng(35.5308, 35.7915),
    zoom: 13,
  ).obs;

  late GoogleMapController mapController;

  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }
}

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MapControllerr());

    return Scaffold(
      body: Column(
        children: [
          // AppBar
          const RPrimaryHeaderContainer(
            child: Column(
              children: [
                RHomeAppbar(
                  title: 'Find Nearest Places',
                  subtitle: 'Maps And Locations',
                  icon: Iconsax.routing,
                ),
                SizedBox(height: RSizes.spaceBtwSections),
              ],
            ),
          ),

          // Google Map with zoom & gestures enabled
          Expanded(
            child: Obx(() => GoogleMap(
              initialCameraPosition: controller.initialCameraPosition.value,
              onMapCreated: controller.onMapCreated,
              myLocationEnabled: true,
              zoomGesturesEnabled: true,
              scrollGesturesEnabled: true,
              markers: {
                Marker(
                  markerId: const MarkerId('center'),
                  position: controller.initialCameraPosition.value.target,
                )
              },
            )),
          ),
        ],
      ),
    );
  }
}
