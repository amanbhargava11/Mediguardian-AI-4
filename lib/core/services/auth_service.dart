import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:get/get.dart';

class AuthService extends GetxService {
  static AuthService get instance => Get.find<AuthService>();

  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  // Current User
  User? get currentUser => _firebaseAuth.currentUser;

  // Auth State Stream
  Stream<User?> get authStateChanges => _firebaseAuth.authStateChanges();

  // Check if logged in
  bool get isLoggedIn => currentUser != null;

  // ✅ LOGIN (Email & Password)
  Future<UserCredential?> login({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential;
    } on FirebaseAuthException catch (e) {
      _handleAuthError(e);
      return null;
    } catch (e) {
      Get.snackbar('Error', e.toString(),
          snackPosition: SnackPosition.BOTTOM);
      return null;
    }
  }

  // ✅ SIGNUP (Email & Password)
  Future<UserCredential?> signup({
    required String email,
    required String password,
    String? name,
  }) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      // Name update karo
      if (name != null && name.isNotEmpty) {
        await credential.user?.updateDisplayName(name);
      }
      return credential;
    } on FirebaseAuthException catch (e) {
      _handleAuthError(e);
      return null;
    } catch (e) {
      Get.snackbar('Error', e.toString(),
          snackPosition: SnackPosition.BOTTOM);
      return null;
    }
  }

  // ✅ LOGOUT
  Future<void> logout() async {
    try {
      await _googleSignIn.signOut();
      await _firebaseAuth.signOut();
    } catch (e) {
      Get.snackbar('Error', e.toString(),
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  // ✅ Google Sign In
  Future<UserCredential?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      return await _firebaseAuth.signInWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      _handleAuthError(e);
      return null;
    } catch (e) {
      Get.snackbar('Error', e.toString(),
          snackPosition: SnackPosition.BOTTOM);
      return null;
    }
  }

  // ✅ Password Reset
  Future<void> resetPassword(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
      Get.snackbar(
        'Success',
        'Password reset email sent!',
        snackPosition: SnackPosition.BOTTOM,
      );
    } on FirebaseAuthException catch (e) {
      _handleAuthError(e);
    }
  }

  // ✅ Error Handler
  void _handleAuthError(FirebaseAuthException e) {
    String message = '';
    switch (e.code) {
      case 'user-not-found':
        message = 'No user found with this email.';
        break;
      case 'wrong-password':
        message = 'Wrong password provided.';
        break;
      case 'email-already-in-use':
        message = 'Email already in use.';
        break;
      case 'weak-password':
        message = 'Password is too weak. Min 6 characters.';
        break;
      case 'invalid-email':
        message = 'Invalid email address.';
        break;
      case 'invalid-credential':
        message = 'Invalid credentials. Check email/password.';
        break;
      case 'too-many-requests':
        message = 'Too many attempts. Try again later.';
        break;
      case 'network-request-failed':
        message = 'Network error. Check your connection.';
        break;
      default:
        message = e.message ?? 'An error occurred.';
    }
    Get.snackbar(
      'Auth Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}