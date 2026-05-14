import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ScannerController extends GetxController {
  final ImagePicker _picker = ImagePicker();

  // Scanner states
  final RxBool isFlashOn = false.obs;
  final RxInt currentCamera = 0.obs; // 0 = back, 1 = front
  final RxBool isScanning = false.obs;
  final RxDouble scanProgress = 0.0.obs;
  final RxString scannedResult = ''.obs;

  // Start scan
  Future<void> startScan() async {
    if (isScanning.value) return;

    isScanning.value = true;
    scannedResult.value = '';
    scanProgress.value = 0.0;

    try {
      for (int i = 1; i <= 10; i++) {
        await Future.delayed(const Duration(milliseconds: 150));
        scanProgress.value = i / 10;
      }

      scannedResult.value = 'Medicine detected successfully';
      Get.snackbar(
        'Scan Complete',
        scannedResult.value,
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: const Duration(seconds: 2),
      );
    } catch (e) {
      scannedResult.value = 'Scan failed';
      Get.snackbar(
        'Error',
        'Failed to scan medicine',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isScanning.value = false;
    }
  }

  // Reset scan
  void resetScan() {
    isScanning.value = false;
    scanProgress.value = 0.0;
    scannedResult.value = '';
  }

  // Toggle flash
  void toggleFlash() {
    isFlashOn.value = !isFlashOn.value;
    Get.snackbar(
      'Flash',
      isFlashOn.value ? 'Flash ON' : 'Flash OFF',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 1),
    );
  }

  // Switch camera
  void switchCamera() {
    currentCamera.value = currentCamera.value == 0 ? 1 : 0;
    Get.snackbar(
      'Camera',
      currentCamera.value == 0 ? 'Back Camera' : 'Front Camera',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 1),
    );
  }

  // Pick from gallery
  Future<void> pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
      );

      if (image != null) {
        scannedResult.value = 'Image selected: ${image.name}';
        Get.snackbar(
          'Success',
          'Image selected from gallery',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.blue,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to pick image from gallery',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  // Pick from camera
  Future<void> pickImageFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
      );

      if (image != null) {
        scannedResult.value = 'Image captured: ${image.name}';
        Get.snackbar(
          'Success',
          'Image captured successfully',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.blue,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to capture image',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}