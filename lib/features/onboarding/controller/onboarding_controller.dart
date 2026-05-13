import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_routes.dart';

class OnboardingController extends GetxController {
  final PageController pageController = PageController();

  final RxInt currentPage = 0.obs;
  final RxBool isLastPage = false.obs;

  void onPageChanged(int index) {
    currentPage.value = index;
    isLastPage.value = index == 2;
  }

  void nextPage() {
    if (currentPage.value < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeOutCubic,
      );
    } else {
      Get.toNamed(AppRoutes.permissions);
    }
  }

  void skip() {
    Get.toNamed(AppRoutes.permissions);
  }

  Future<void> completeOnboarding() async {
    // TODO: Save local onboarding state
    Get.offAllNamed(AppRoutes.login);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}