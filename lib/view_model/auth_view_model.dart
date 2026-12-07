import 'dart:async';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../services/auth_services.dart';

class AuthViewModel with ChangeNotifier {
  final AuthService _authService = AuthService();

  bool isLoading = false;
  String? userName;
  String? errorMessage;
  bool needsEmailConfirmation = false;

  Future<void> getUser() async {
    try {
      final supabase = Supabase.instance.client;
      final currentUser = supabase.auth.currentUser;

      if (currentUser == null) {
        userName = 'User';
        notifyListeners();
        return;
      }

      final String metadataName =
          currentUser.userMetadata?['full_name']?.toString().trim() ??
              currentUser.userMetadata?['name']?.toString().trim() ??
              '';

      final response = await supabase
          .from('users')
          .select('name')
          .eq('id', currentUser.id)
          .maybeSingle();

      final String tableName = response?['name']?.toString().trim() ?? '';

      if (metadataName.isNotEmpty) {
        userName = metadataName;

        await supabase.from('users').upsert({
          'id': currentUser.id,
          'name': metadataName,
          'email': currentUser.email ?? '',
        });
      } else if (tableName.isNotEmpty) {
        userName = tableName;
      } else {
        userName = 'User';
      }

      notifyListeners();
    } catch (e) {
      userName = 'User';
      notifyListeners();
      debugPrint('GET USER ERROR: $e');
    }
  }

  Future<bool> login(String email, String password) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      await _authService.login(email, password);
      await getUser();

      return true;
    } on AuthException catch (e) {
      errorMessage = e.message;
      debugPrint('LOGIN ERROR: ${e.message}');
      return false;
    } catch (e) {
      errorMessage = e.toString();
      debugPrint('LOGIN ERROR: $e');
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> signup(String name, String email, String password) async {
    try {
      isLoading = true;
      errorMessage = null;
      needsEmailConfirmation = false;
      notifyListeners();

      final supabase = Supabase.instance.client;

      final AuthResponse response = await supabase.auth.signUp(
        email: email,
        password: password,
        data: {
          'name': name,
          'full_name': name,
        },
      );

      final user = response.user;

      if (user == null) {
        errorMessage = 'Signup failed: user is null';
        debugPrint('Signup failed: user is null');
        return false;
      }

      // Only upsert from the client when an authenticated session exists.
      // When email confirmation is enabled, session is null and the database
      // trigger handles creating the row in public.users.
      if (response.session != null) {
        await supabase.from('users').upsert({
          'id': user.id,
          'name': name,
          'email': email,
        });
      } else {
        needsEmailConfirmation = true;
      }

      userName = name;
      notifyListeners();

      return true;
    } on AuthException catch (e) {
      errorMessage = e.message;
      debugPrint('SIGNUP ERROR: ${e.message}');
      return false;
    } on PostgrestException catch (e) {
      errorMessage = e.message;
      debugPrint('SIGNUP ERROR: $e');
      return false;
    } catch (e) {
      errorMessage = e.toString();
      debugPrint('SIGNUP ERROR: $e');
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> loginWithGoogle() async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      final launched = await _authService.signInWithGoogle();
      if (!launched) {
        errorMessage = 'Could not launch Google sign-in';
      }
      return launched;
    } on AuthException catch (e) {
      errorMessage = e.message;
      debugPrint('GOOGLE LOGIN ERROR: ${e.message}');
      return false;
    } catch (e) {
      errorMessage = e.toString();
      debugPrint('GOOGLE LOGIN ERROR: $e');
      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  /// Listens for OAuth sign-in completion (e.g., mobile deep-link redirect)
  /// and invokes [onSignedIn] after hydrating user metadata.
  StreamSubscription<AuthState> listenToOAuthSignIn({
    required bool Function() canHandle,
    required VoidCallback onSignedIn,
  }) {
    var handled = false;
    return Supabase.instance.client.auth.onAuthStateChange.listen((data) async {
      if (handled || !canHandle()) return;
      if (data.event == AuthChangeEvent.signedIn && data.session != null) {
        handled = true;
        await getUser();
        if (canHandle()) {
          onSignedIn();
        }
      }
    });
  }
}