// 2415051064 - Made Bagus Buda Ariawan
import 'package:flutter_test/flutter_test.dart';
import 'package:renponsive_navigation/models/course.dart';
import 'package:renponsive_navigation/providers/course_provider.dart';
import 'package:renponsive_navigation/repositories/course_repository.dart';
import 'package:renponsive_navigation/services/course_data_source.dart';

class FakeCourseService implements CourseDataSource {
  final bool shouldFail;
  final List<Course> _items;
  int _nextId = 3;

  FakeCourseService({this.shouldFail = false})
      : _items = [
          const Course(
            id: 1,
            code: 'MOB01',
            title: 'Git & GitHub',
            credits: 2,
            status: 'done',
          ),
          const Course(
            id: 2,
            code: 'MOB05',
            title: 'State Management',
            credits: 3,
            status: 'active',
          ),
        ];

  @override
  Future<List<Course>> getCourses() async {
    if (shouldFail) {
      throw Exception('Simulasi gagal memuat data course');
    }
    return List<Course>.unmodifiable(_items);
  }

  @override
  Future<Course> createCourse(Course course) async {
    if (shouldFail) {
      throw Exception('Simulasi gagal membuat course');
    }
    final created = Course(
      id: _nextId++,
      code: course.code,
      title: course.title,
      credits: course.credits,
      status: course.status,
    );
    _items.add(created);
    return created;
  }

  @override
  Future<void> updateCourse(int id, Course course) async {
    if (shouldFail) {
      throw Exception('Simulasi gagal memperbarui course');
    }
    final index = _items.indexWhere((c) => c.id == id);
    if (index == -1) {
      throw Exception('Course dengan ID $id tidak ditemukan');
    }
    _items[index] = Course(
      id: id,
      code: course.code,
      title: course.title,
      credits: course.credits,
      status: course.status,
    );
  }

  @override
  Future<void> deleteCourse(int id) async {
    if (shouldFail) {
      throw Exception('Simulasi gagal menghapus course');
    }
    _items.removeWhere((c) => c.id == id);
  }
}

void main() {
  group('CourseProvider CRUD & State Unit Test (2415051064)', () {
    test('loadCourses berhasil memuat data dan menghitung statistik', () async {
      final repo = CourseRepository(FakeCourseService());
      final provider = CourseProvider(repo);

      await provider.loadCourses();

      expect(provider.isLoading, false);
      expect(provider.error, isNull);
      expect(provider.courses.length, 2);
      expect(provider.totalCredits, 5);
      expect(provider.doneCount, 1);
      expect(provider.activeCount, 1);
    });

    test('loadCourses mengisi state error ketika service gagal', () async {
      final repo = CourseRepository(FakeCourseService(shouldFail: true));
      final provider = CourseProvider(repo);

      await provider.loadCourses();

      expect(provider.isLoading, false);
      expect(provider.error, isNotNull);
      expect(provider.error, contains('Simulasi gagal memuat data course'));
      expect(provider.courses, isEmpty);
    });

    test('createCourse menambah course baru dan me-refresh daftar', () async {
      final repo = CourseRepository(FakeCourseService());
      final provider = CourseProvider(repo);
      await provider.loadCourses();

      final created = await provider.createCourse(
        const Course(
          code: 'MOB09',
          title: 'Supabase Integration',
          credits: 3,
          status: 'planned',
        ),
      );

      expect(created.id, 3);
      expect(provider.courses.length, 3);
      expect(provider.courses.last.code, 'MOB09');
      expect(provider.totalCredits, 8);
    });

    test('updateCourse memperbarui data course sesuai ID', () async {
      final repo = CourseRepository(FakeCourseService());
      final provider = CourseProvider(repo);
      await provider.loadCourses();

      await provider.updateCourse(
        2,
        const Course(
          id: 2,
          code: 'MOB05',
          title: 'State Management (Revisi)',
          credits: 4,
          status: 'done',
        ),
      );

      final updated = provider.courses.firstWhere((c) => c.id == 2);
      expect(updated.title, 'State Management (Revisi)');
      expect(updated.credits, 4);
      expect(updated.status, 'done');
      expect(provider.doneCount, 2);
      expect(provider.totalCredits, 6);
    });

    test('deleteCourse menghapus course dan membersihkan data dari favorites', () async {
      final repo = CourseRepository(FakeCourseService());
      final provider = CourseProvider(repo);
      await provider.loadCourses();

      provider.toggleFavorite('MOB05');
      expect(provider.isFavorite('MOB05'), true);
      expect(provider.favoriteCount, 1);

      await provider.deleteCourse(2);

      expect(provider.courses.length, 1);
      expect(provider.courses.any((c) => c.id == 2), false);
      expect(provider.isFavorite('MOB05'), false);
      expect(provider.favoriteCount, 0);
    });

    test('setStatusFilter dan filterCourses menyaring berdasarkan status & query', () async {
      final repo = CourseRepository(FakeCourseService());
      final provider = CourseProvider(repo);
      await provider.loadCourses();

      provider.setStatusFilter('active');
      expect(provider.filterCourses('').length, 1);
      expect(provider.filterCourses('').first.code, 'MOB05');

      provider.setStatusFilter('all');
      final searchResult = provider.filterCourses('git');
      expect(searchResult.length, 1);
      expect(searchResult.first.code, 'MOB01');
    });
  });
}