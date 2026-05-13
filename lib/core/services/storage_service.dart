// Storage Service
import 'dart:io';

import 'package:get/get.dart';

class StorageService extends GetxService {

  Future<String?> uploadFile({
    required File file,
    required String path,
  }) async {

    print('Storage upload disabled');

    return null;
  }
}