import 'package:get/get.dart';

class WaterTrackerController
    extends GetxController {
  final RxInt intake = 5.obs;

  final RxInt goal = 8.obs;

  final RxDouble progress = 0.62.obs;

  void addWater() {
    if (intake.value < goal.value) {
      intake.value++;
      progress.value =
          intake.value / goal.value;
    }
  }
}