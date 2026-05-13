import 'package:get/get.dart';

class AuthService extends GetxService {

  Future<void> login({
    required String email,
    required String password,
  }) async {

    print('Login disabled');
  }

  Future<void> signup({
    required String email,
    required String password,
  }) async {

    print('Signup disabled');
  }

  Future<void> logout() async {

    print('Logout disabled');
  }

  Future<void> resetPassword(
    String email,
  ) async {

    print('Reset password disabled');
  }
}