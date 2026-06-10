import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:flutter/foundation.dart';

class StudentService {
  final supabase = Supabase.instance.client;

  Future<List> getStudentProfiles() async {
    return await supabase
        .from('profiles')
        .select()
        .eq('role', 'student')
        .order('full_name');
  }

  Future<List> getClasses() async {
    return await supabase.from('classes').select().order('class_name');
  }

  Future<List> getGuardians() async {
    return await supabase.from('guardians').select().order('full_name');
  }

  Future<List> getsubjects() async {
    return await supabase.from('subjects').select().order('subject_name');
  }

  Future<List<dynamic>> getStudents() async {
    final data = await supabase.from('students').select('''
          id,
          admission_number,
          gender,
          profiles(
            full_name,
            phone
          ),
          classes(
            class_name
          )
        ''');

    return data;
  }

  Future<void> addStudent({
    required String profileId,

    required String admission,

    required String classId,

    required String gender,

    required DateTime birthDate,

    required String address,

    required String guardianId,
  }) async {
    await supabase.from("students").insert({
      "profile_id": profileId,

      "admission_number": admission,

      "class_id": classId,

      "gender": gender,

      "birth_date": birthDate.toIso8601String(),

      "address": address,

      "guardian_id": guardianId,
    });
  }

  Future<Map<String, dynamic>?> getStudentDetails(String studentId) async {
    try {
      final response = await Supabase.instance.client
          .from('students')
          .select('''
          *,
          profiles (
            name,
            phone,
            email
          ),
          classes (
            name
          ),
          guardians (
            name
          ),
          student_enrollments (
            academic_year,
            status,
            created_at
          )
        ''')
          .eq('id', studentId)
          .order(
            'created_at',
            referencedTable: 'student_enrollments',
            ascending: false,
          )
          .limit(1, referencedTable: 'student_enrollments')
          .single();

      final profile = response['profiles'] as Map<String, dynamic>? ?? {};
      final cls = response['classes'] as Map<String, dynamic>? ?? {};
      final guardian = response['guardians'] as Map<String, dynamic>? ?? {};
      final enrollments = response['student_enrollments'] as List<dynamic>;
      final enrollment = enrollments.isNotEmpty
          ? enrollments.first as Map<String, dynamic>
          : <String, dynamic>{};

      return {
        'name': profile['name'] ?? response['name'],
        'admission': response['admission'],
        'gender': response['gender'],
        'birth_date': response['birth_date'] != null
            ? DateTime.tryParse(response['birth_date'])
            : null,
        'address': response['address'],
        'phone': profile['phone'] ?? response['phone'],
        'email': profile['email'] ?? response['email'],
        'class_name': cls['name'],
        'guardian_name': guardian['name'],
        'academic_year': enrollment['academic_year'],
        'status': enrollment['status'] ?? 'Active',
      };
    } on PostgrestException catch (e) {
      debugPrint('getStudentDetails Supabase error: ${e.message}');
      rethrow;
    } catch (e) {
      debugPrint('getStudentDetails error: $e');
      rethrow;
    }
  }

  Future<void> updateStudent({
  required String id,
  required String profileId,
  required String admissionNumber,
  required String classId,
  required String gender,
  required DateTime birthDate,
  required String address,
}) async {
  try {
    await Supabase.instance.client
        .from('students')
        .update({
          'profile_id': profileId,
          'admission_number': admissionNumber,
          'class_id': classId,
          'gender': gender,
          'birth_date': birthDate.toIso8601String(),
          'address': address,
        })
        .eq('id', id);
  } catch (e) {
    print('updateStudent error: $e');
    rethrow;
  }
}

  Future<void> addGuardian({
    required String name,
    required String phone,
    required String email,
    required String address,
    required String occupation,
    required String relationship,
  }) async {
    await Supabase.instance.client.from('guardians').insert({
      'name': name,
      'phone': phone,
      'email': email,
      'address': address,
      'occupation': occupation,
      'relationship': relationship,
    });
  }

  Future<void> addClass({
    required String name,
    required String section,
 required String? academicYearId,
    required String level,
  }) async {
    await Supabase.instance.client.from('classes').insert({
      'class_name': name,
      'section': section,
      'academic_year_id':academicYearId
      
    });
  }

Future<List<Map<String, dynamic>>> getAcademicYears() async {
  final response = await Supabase.instance.client
      .from('academic_year')
      .select()
      .order('year_name', ascending: false);

  return List<Map<String, dynamic>>.from(response);
}



  Future<void> addSubject({
    required String name,
    required String code,
    required String description,
    required int credits,
    required String type,
  }) async {
    await Supabase.instance.client.from('subjects').insert({
      'subject_name': name,
      'subject_code': code,
    });
  }

 Future<void> addTeacher({
  required String employeeNumber,
  required String specialization,
  required String qualification,
  required double salary,
  required String address,
}) async {
  try {
    await Supabase.instance.client.from('teachers').insert({
      'employee_number': employeeNumber,
      'specialization': specialization,
      'qualification': qualification,
      'salary': salary,
      'address': address,
    });
  } catch (e) {
    throw Exception('Error adding teacher: $e');
  }
}
}
