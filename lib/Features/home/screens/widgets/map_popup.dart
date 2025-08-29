import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:resqtraining/core/constants/colors.dart';

class MapScreen extends StatelessWidget {
  final double lat;
  final double lon;
  final String title; // optional

  const MapScreen({super.key, required this.lat, required this.lon, this.title = ''});

  @override
  Widget build(BuildContext context) {
    final LatLng position = LatLng(lat, lon);

    return Scaffold(
      appBar: AppBar(
        title: Text(title.isEmpty ? 'Location' : title),
        backgroundColor: RColors.primary,
      ),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(target: position, zoom: 10), // city/country level
        markers: {
          Marker(markerId: const MarkerId('newsLocation'), position: position),
        },
        zoomGesturesEnabled: true,
        scrollGesturesEnabled: true,
        rotateGesturesEnabled: true,
        tiltGesturesEnabled: true,
        gestureRecognizers: <Factory<OneSequenceGestureRecognizer>>{
          Factory<OneSequenceGestureRecognizer>(() => EagerGestureRecognizer()),
        },
      ),
    );
  }
}
