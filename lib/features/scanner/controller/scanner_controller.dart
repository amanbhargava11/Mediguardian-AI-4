import 'package:get/get.dart';

class ScannerController extends GetxController {
  final RxBool flashEnabled = false.obs;
  final RxBool isFrontCamera = false.obs;
  final RxBool isScanning = false.obs;

  final RxDouble confidence = 0.94.obs;
  final RxDouble safetyScore = 0.88.obs;

  void toggleFlash() {
    flashEnabled.value = !flashEnabled.value;
  }

  void switchCamera() {
    isFrontCamera.value = !isFrontCamera.value;
  }

  Future<void> startScan() async {
    isScanning.value = true;

    await Future.delayed(
      const Duration(seconds: 2),
    );

    isScanning.value = false;

    Get.toNamed('/scanner-results');
  }
}