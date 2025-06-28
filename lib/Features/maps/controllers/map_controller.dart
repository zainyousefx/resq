import 'package:flutter/cupertino.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter/material.dart';

import '../../../core/connection/dio_remote.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/images_strings.dart';
import '../../../core/utils/popups/loaders.dart';

class MapControllerr extends GetxController {
  final Rx<CameraPosition> initialCameraPosition = const CameraPosition(
    target: LatLng(35.5308, 35.7915),
    zoom: 13,
  ).obs;

  late GoogleMapController mapController;
  final RxSet<Marker> markers = <Marker>{}.obs;
  final RxSet<Polyline> polylines = <Polyline>{}.obs;

  final selectedType = 'hospital'.obs;
  final isLoading = false.obs;

  BitmapDescriptor? hospitalIcon;
  BitmapDescriptor? shelterIcon;
  BitmapDescriptor? policeIcon;

  Set<Marker> get markerSet => markers.toSet();
  Set<Polyline> get polylineSet => polylines.toSet();

  // Cache user location
  Position? _cachedPosition;

  Future<Position> _getUserPosition() async {
    if (_cachedPosition != null) return _cachedPosition!;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw Exception('Location permission denied');
      }
    }
    if (permission == LocationPermission.deniedForever) {
      throw Exception('Location permission denied forever');
    }

    _cachedPosition = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
    return _cachedPosition!;
  }

  @override
  void onInit() {
    super.onInit();
    _loadMarkerIcons();
  }

  Future<void> _loadMarkerIcons() async {
    hospitalIcon = await BitmapDescriptor.asset(
        const ImageConfiguration(size: Size(48, 48)), RImages.hospitalIcon);
    shelterIcon = await BitmapDescriptor.asset(
        const ImageConfiguration(size: Size(48, 48)), RImages.shelterIcon);
    policeIcon = await BitmapDescriptor.asset(
        const ImageConfiguration(size: Size(48, 48)), RImages.policeIcon);
  }

  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

  Future<void> fetchMarkersByType(String type) async {
    try {
      isLoading.value = true;
      selectedType.value = type;

      // Clear previous polylines when switching marker types
      polylines.clear();

      final position = await _getUserPosition();

      final lat = position.latitude;
      final lon = position.longitude;

      final dio = DioSingleton().dioInstance;
      final response = await dio.post(
        '/api/maps/path/suggest/?type=$type',
        data: {
          "lat": lat.toString(),
          "lon": lon.toString(),
        },
      );

      if (response.statusCode == 200 && response.data is List) {
        final List paths = response.data;
        Set<Marker> newMarkers = {};

        for (int i = 0; i < paths.length; i++) {
          final item = paths[i];
          if (item == null || item is! Map || !item.containsKey('path')) continue;

          final path = item['path'];
          if (path is List && path.isNotEmpty) {
            final last = path.last;
            final double? endLat = double.tryParse('${last['lat']}');
            final double? endLon = double.tryParse('${last['lon']}');

            if (endLat != null && endLon != null) {
              BitmapDescriptor icon;
              switch (type) {
                case 'hospital':
                  icon = hospitalIcon ?? BitmapDescriptor.defaultMarker;
                  break;
                case 'school':
                  icon = shelterIcon ?? BitmapDescriptor.defaultMarker;
                  break;
                case 'police':
                  icon = policeIcon ?? BitmapDescriptor.defaultMarker;
                  break;
                default:
                  icon = BitmapDescriptor.defaultMarker;
              }

              newMarkers.add(Marker(
                markerId: MarkerId('marker_${type}_$i'),
                position: LatLng(endLat, endLon),
                icon: icon,
                infoWindow: InfoWindow(
                  title: '$type ${i + 1}',
                  onTap: () => fetchAndDrawRoute(LatLng(endLat, endLon)),
                ),
              ));

              if (i == paths.length - 1) {
                mapController.animateCamera(
                  CameraUpdate.newLatLngZoom(LatLng(endLat, endLon), 14),
                );
              }
            }
          }
        }

        markers.value = newMarkers;
      } else {
        RLoaders.errorSnackBar(title: "Unexpected response format:", message:response.data );
      }
    } catch (e) {
      RLoaders.errorSnackBar(title: "Error fetching markers:", message:e );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchAndDrawRoute(LatLng destination) async {
    try {
      isLoading.value = true;
      final userPosition = await _getUserPosition();

      final dio = DioSingleton().dioInstance;
      final response = await dio.post('/api/maps/path/route/', data: {
        "start": {
          "lat": userPosition.latitude.toString(),
          "lon": userPosition.longitude.toString(),
        },
        "end": {
          "lat": destination.latitude.toString(),
          "lon": destination.longitude.toString(),
        },
      });

      if (response.statusCode == 200 && response.data['path'] is List) {
        final List pathPoints = response.data['path'];

        final List<LatLng> polylineCoords = pathPoints.map<LatLng>((point) {
          return LatLng(point['lat'], point['lon']);
        }).toList();

        polylines.clear(); // Clear old routes
        polylines.add(Polyline(
          polylineId: const PolylineId('route'),
          color: RColors.primary,
          width: 5,
          points: polylineCoords,
        ));

        // Zoom to fit route bounds
        mapController.animateCamera(
          CameraUpdate.newLatLngBounds(
            _boundsFromLatLngList(polylineCoords),
            100,
          ),
        );
      } else {
        RLoaders.errorSnackBar(title: "Invalid route response:", message:response.data );
      }
    } catch (e, s) {
      RLoaders.errorSnackBar(title: "Error fetching route:", message:"$e\n$s" );
    } finally {
      isLoading.value = false;
    }
  }

  LatLngBounds _boundsFromLatLngList(List<LatLng> list) {
    double x0 = list.first.latitude, x1 = list.first.latitude;
    double y0 = list.first.longitude, y1 = list.first.longitude;

    for (LatLng latLng in list) {
      if (latLng.latitude < x0) x0 = latLng.latitude;
      if (latLng.latitude > x1) x1 = latLng.latitude;
      if (latLng.longitude < y0) y0 = latLng.longitude;
      if (latLng.longitude > y1) y1 = latLng.longitude;
    }

    return LatLngBounds(
      southwest: LatLng(x0, y0),
      northeast: LatLng(x1, y1),
    );
  }
}
