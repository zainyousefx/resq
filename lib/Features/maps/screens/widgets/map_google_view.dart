import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../controllers/map_controller.dart';

class MapGoogleView extends StatelessWidget {
  const MapGoogleView({super.key});

  @override
  Widget build(BuildContext context) {
    final MapControllerr controller = Get.find();

    return Obx(() => GoogleMap(
      initialCameraPosition: controller.initialCameraPosition.value,
      onMapCreated: controller.onMapCreated,
      myLocationEnabled: true,
      zoomGesturesEnabled: true,
      scrollGesturesEnabled: true,
      markers: controller.markerSet,
      polylines: controller.polylineSet,
    ));
  }
}
