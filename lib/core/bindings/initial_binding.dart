import 'package:get/get.dart';

class InitialBinding extends Bindings {

  @override
  void dependencies() {

    // Firebase services disabled temporarily

  }
}






// import 'package:get/get.dart';

// import '../services/auth_service.dart';
// import '../services/firestore_service.dart';
// import '../services/notification_service.dart';
// import '../services/storage_service.dart';

// class InitialBinding extends Bindings {
//   @override
//   void dependencies() {
//     Get.put<AuthService>(
//       AuthService(),
//       permanent: true,
//     );

//     Get.put<FirestoreService>(
//       FirestoreService(),
//       permanent: true,
//     );

//     Get.put<StorageService>(
//       StorageService(),
//       permanent: true,
//     );

//     Get.put<NotificationService>(
//       NotificationService(),
//       permanent: true,
//     );
//   }
// }