import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter/foundation.dart'; // Required for kIsWeb

class AuthService {
  final supabase = Supabase.instance.client;

  /// 🔐 LOGIN WITH EMAIL
  Future<void> login(String email, String password) async {
    await supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  /// 📝 SIGNUP WITH EMAIL + SAVE NAME
  Future<void> signup(String email, String password, String name) async {
    final response = await supabase.auth.signUp(
      email: email,
      password: password,
    );

    final user = response.user;

    if (user != null) {
      await supabase.from('users').insert({
        'id': user.id,
        'name': name,
      });
    }
  }

  //  LOGIN WITH GOOGLE
  Future<bool> signInWithGoogle() async {
    return await supabase.auth.signInWithOAuth(
      OAuthProvider.google,
      // For Web, use the active origin; for mobile, use the registered deep link.
      redirectTo: kIsWeb
          ? Uri.base.origin
          : 'io.supabase.flutter://login-callback',
    );
  }

  /// 🚪 LOGOUT
  Future<void> signOut() async {
    await supabase.auth.signOut();
  }
}