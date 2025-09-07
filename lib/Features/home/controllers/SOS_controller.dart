
import 'dart:async';
import 'dart:convert';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import '../../../core/connection/dio_remote.dart';
import '../../../core/connection/websocket.dart';
import '../../../core/utils/popups/loaders.dart';
import '../../../data/services/auth_service.dart';
import '../../../data/services/geolocater.dart';
import '../models/emergency_type_model.dart';

class SosController extends GetxController {
  final RxList<EmergencyType> emergencyTypes = <EmergencyType>[].obs;
  final RxSet<String> selectedTypes = <String>{}.obs;
  final RxBool isLoading = true.obs;
  final RxBool isAnonymous = false.obs;
  final RxBool isSubmitting = false.obs;


  @override
  void onInit() {
    fetchEmergencyTypes();
    super.onInit();
  }

  void fetchEmergencyTypes() async {
    try {
      isLoading.value = true;
      final response = await DioSingleton().dioInstance.get("/api/alerts/emergency/types/");
      final List data = response.data;
      emergencyTypes.value = data.map((e) => EmergencyType.fromJson(e)).toList();
    } catch (e) {
      Get.snackbar("Error", "Failed to load emergency types");
    } finally {
      isLoading.value = false;
    }
  }

  void toggleSelection(String type) {
    if (selectedTypes.contains(type)) {
      selectedTypes.remove(type);
    } else {
      selectedTypes.add(type);
    }
  }

  void submitSelection() async {
    if (selectedTypes.isEmpty) return;

    try {
      isSubmitting.value = true;
      final ws = WebSocketChannels();
      Position location = await GeolocatorService.getLocation();

      // Wait for WebSocket to be connected (optional)
      if (!ws.isConnected) {
        final token = await AuthService.getAccessToken();
        await ws.connect("$token", "wss://resqserver.up.railway.app/ws/alerts/location/");
      }



      // Prepare the data
      final payload = {
        "lat": location.latitude.toStringAsFixed(4),
        "lon": location.longitude.toStringAsFixed(4),
        "anonymous": isAnonymous.value,
        "emergency_type": selectedTypes.toList(),
      };
      print("Sending SOS payload: ${jsonEncode(payload)}");



      // Send over WebSocket
      ws.sendMessage(jsonEncode(payload));

      // ✅ Listen only once for the server response
      late StreamSubscription sub;
      sub = ws.getMessages().listen(
            (data) {
          try {
            final response = jsonDecode(data);

            if (response is Map && response.containsKey('data')) {
              final serverMsg = response['data'].toString();

              if (serverMsg == 'Report Saved Waiting To Be Verified!') {
                RLoaders.successSnackBar(
                  title: "SOS Sent",
                  message: serverMsg,
                );
              } else if (serverMsg == 'SOS Sent!') {
                RLoaders.successSnackBar(
                  title: "SOS Confirmed",
                  message: serverMsg,
                );
              } else {
                RLoaders.errorSnackBar(
                  title: "Unexpected Response",
                  message: serverMsg,
                );
              }
            } else {
              RLoaders.errorSnackBar(
                title: "Invalid Response",
                message: data.toString(),
              );
            }
          } catch (_) {
            // Fallback if response isn’t JSON
            RLoaders.successSnackBar(
              title: "Response",
              message: data.toString(),
            );
          } finally {
            sub.cancel(); // 🛑 stop listening after the first message
          }
        },
        onError: (err) {
          RLoaders.errorSnackBar(
            title: "WebSocket Error",
            message: err.toString(),
          );
          sub.cancel();
        },
      );
    } catch (e) {
      RLoaders.errorSnackBar(
        title: "Error",
        message: "Failed to send SOS: $e",
      );
    } finally {
      isSubmitting.value = false;
    }
  }
}

