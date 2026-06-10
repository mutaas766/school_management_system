import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final supabase = Supabase.instance.client;

  Future<void> login({
    required String email,
    required String password,
  }) async {
    await supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  /// Returns the new user's ID so the caller can immediately create a profile
  /// without relying on currentUser (which is null when email confirmation is on).
  Future<String> register({
    required String email,
    required String password,
  }) async {
    final response = await supabase.auth.signUp(
      email: email,
      password: password,
    );

    final uid = response.user?.id;
    if (uid == null) {
      throw Exception(
        'Sign-up succeeded but no user ID was returned. '
        'If email confirmation is enabled in Supabase, disable it under '
        'Authentication → Providers → Email → "Confirm email" toggle.',
      );
    }
    return uid;
  }

  Future<void> logout() async {
    await supabase.auth.signOut();
  }
}