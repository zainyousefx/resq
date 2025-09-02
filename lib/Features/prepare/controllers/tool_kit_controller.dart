import 'package:get/get.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:torch_light/torch_light.dart';

class ToolkitController extends GetxController {
  var isSafe = false.obs;
  var flashlightOn = false.obs;
  var alarmOn = false.obs;
  var sirenOn = false.obs;

  final AudioPlayer _alarmPlayer = AudioPlayer();
  final AudioPlayer _sirenPlayer = AudioPlayer();

 // on/off flashlight
  Future<void> toggleFlashlight(bool value) async {
    flashlightOn.value = value;
    try {
      if (flashlightOn.value) {
        await TorchLight.enableTorch();
      } else {
        await TorchLight.disableTorch();
      }
    } catch (e) {
      flashlightOn.value = false;
      Get.snackbar("sorry", "flash is not supported on this device");
    }
  }

  // on/off alarm
  Future<void> toggleAlarm(bool value) async {
    alarmOn.value = value;
    if (alarmOn.value) {
      await _alarmPlayer.play(AssetSource("sounds/alarmy.mp3"), volume: 1.0);
    } else {
      await _alarmPlayer.stop();
    }
  }


  @override
  void onClose() {
    _alarmPlayer.dispose();
    _sirenPlayer.dispose();
    super.onClose();
  }
}