// 2415051064 - Made Bagus Buda Ariawan
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/course.dart';
import 'course_data_source.dart';

class CourseSupabaseService implements CourseDataSource {
  CourseSupabaseService(this._client);

  final SupabaseClient _client;
  static const String _table = 'courses';

  @override
  Future<List<Course>> getCourses() async {
    final response = await _client
        .from(_table)
        .select('id, code, title, credits, status')
        .order('id', ascending: true);

    return (response as List<dynamic>)
        .map((e) => Course.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  @override
  Future<Course> createCourse(Course course) async {
    final response = await _client
        .from(_table)
        .insert(course.toJson())
        .select('id, code, title, credits, status')
        .single();

    return Course.fromJson(response);
  }

  @override
  Future<void> updateCourse(int id, Course course) async {
    await _client
        .from(_table)
        .update(course.toJson())
        .eq('id', id);
  }

  @override
  Future<void> deleteCourse(int id) async {
    await _client
        .from(_table)
        .delete()
        .eq('id', id);
  }
}