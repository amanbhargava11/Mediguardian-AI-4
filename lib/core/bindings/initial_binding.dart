import 'package:get/get.dart';
import '../services/auth_service.dart';
import '../../features/auth/controller/auth_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Pehle Service register karo
    Get.put<AuthService>(
      AuthService(),
      permanent: true,
    );

    // Phir Controller register karo
    Get.put<AuthController>(
      AuthController(),
      permanent: true,
    );
  }
}