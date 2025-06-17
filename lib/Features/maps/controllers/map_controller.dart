import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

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
