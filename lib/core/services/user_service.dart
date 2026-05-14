import 'package:firebase_auth/firebase_auth.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class UserService {

  final supabase = Supabase.instance.client;

  Future<Map<String, dynamic>?> getUserData() async {

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) return null;

    final response = await supabase
        .from('user')
        .select()
        .eq('id', user.uid)
        .single();

    return response;
  }
}