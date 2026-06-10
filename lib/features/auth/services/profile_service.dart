import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileService {
  final _client = Supabase.instance.client;

  Future<void> createProfile({
    required String uid,
    required String name,
    required String role,
    required String email,
  }) async {
    await _client.from('profiles').insert({
      'id': uid,
      'email':email,
      'full_name': name,
      'role': role,
    });
  }

  Future<String> getRole() async {
    final uid = _client.auth.currentUser!.id;

    final data = await _client
        .from('profiles')
        .select('role')
        .eq('id', uid)
        .maybeSingle(); // won't crash if row is missing

    if (data == null) {
      throw Exception(
        'No profile found for this user. '
        'Please insert a row in the profiles table for uid: $uid',
      );
    }

    return data['role'] as String;
  }
}