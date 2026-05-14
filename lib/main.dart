import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'app/app.dart';

Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();
  await Supabase.initialize(
  url: 'https://obazadsveawpotmnfkfe.supabase.co',
  anonKey: 'sb_publishable_EH4OR4L_-FOqYZsiv9UfnQ_jCLLxbFM',
);

  final user =
      FirebaseAuth.instance.currentUser;

  runApp(
    MediGuardianApp(
      isLoggedIn: user != null,
    ),
  );
}