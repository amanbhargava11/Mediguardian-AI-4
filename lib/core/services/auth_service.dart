import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class AuthService extends GetxService {

  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  User? get currentUser =>
      _auth.currentUser;

  Stream<User?> get authStateChanges =>
      _auth.authStateChanges();

  // LOGIN
  Future<UserCredential> login({
    required String email,
    required String password,
  }) async {

    return await _auth
        .signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // SIGNUP
  Future<UserCredential> signup({
    required String email,
    required String password,
  }) async {

    return await _auth
        .createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  // LOGOUT
  Future<void> logout() async {

    await _auth.signOut();
  }

  // RESET PASSWORD
  Future<void> resetPassword(
    String email,
  ) async {

    await _auth
        .sendPasswordResetEmail(
      email: email,
    );
  }
}