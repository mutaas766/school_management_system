import 'package:supabase_flutter/supabase_flutter.dart';

class DashboardService {
  final supabase = Supabase.instance.client;

  // Count students
  Future<int> getStudentsCount() async {
    final response = await supabase
        .from('students')
        .select('id');

    return response.length;
  }

  // Count teachers
  Future<int> getTeachersCount() async {
    final response = await supabase
        .from('teachers')
        .select('id');

    return response.length;
  }
}