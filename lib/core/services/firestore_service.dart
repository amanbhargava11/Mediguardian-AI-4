import 'package:get/get.dart';

class FirestoreService extends GetxService {

  Future<void> saveUserProfile({
    required String uid,
    required Map<String, dynamic> data,
  }) async {

    print('Firestore disabled');
  }
}