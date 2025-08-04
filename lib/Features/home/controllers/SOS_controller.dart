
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
        await ws.connect("$token", "wss://resq-zqbn.onrender.com/ws/alerts/location/");
      }

      // Prepare the data
      final payload = {
        "lat": double.parse(location.latitude.toStringAsFixed(7)),
        "lon": double.parse(location.longitude.toStringAsFixed(7)),
        "anonymous": isAnonymous.value,
        "emergency_type": selectedTypes.toList(),
      };
      print("Sending SOS payload: ${jsonEncode(payload)}");



      // Send over WebSocket
      ws.sendMessage(jsonEncode(payload));

      // Feedback
      RLoaders.successSnackBar(title: "SOS Sent", message: "Your emergency types have been sent!");
    } catch (e) {
      RLoaders.errorSnackBar(title: "Error", message: "Failed to send SOS: $e");
    }finally {
      isSubmitting.value = false;  // Stop loading indicator
    }
  }
}

