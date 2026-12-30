// 2415051064 - Made Bagus Buda Ariawan
import 'package:flutter_test/flutter_test.dart';
import 'package:renponsive_navigation/models/course.dart';
import 'package:renponsive_navigation/providers/course_provider.dart';
import 'package:renponsive_navigation/repositories/course_repository.dart';
import 'package:renponsive_navigation/services/course_data_source.dart';

class FakeCourseService implements CourseDataSource {
  final bool shouldFail;

  FakeCourseService({this.shouldFail = false});

  @override
  Future<List<Course>> getCourses() async {
    if (shouldFail) {
      throw Exception('Simulasi gagal memuat data course');
    }
    return const [
      Course(id: 1, code: 'MOB01', title: 'Git & GitHub', credits: 2, status: 'done'),
      Course(id: 2, code: 'MOB05', title: 'State Management', credits: 3, status: 'active'),
    ];
  }

  @override
  Future<Course> createCourse(Course course) async => course;

  @override
  Future<void> updateCourse(int id, Course course) async {}

  @override
  Future<void> deleteCourse(int id) async {}
}

void main() {
  group('CourseProvider Unit Test (2415051064)', () {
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

    test('toggleFavorite menambah, menghapus, dan sinkron dengan favoriteCount', () async {
      final repo = CourseRepository(FakeCourseService());
      final provider = CourseProvider(repo);
      await provider.loadCourses();

      expect(provider.favoriteCount, 0);

      provider.toggleFavorite('MOB05');
      expect(provider.isFavorite('MOB05'), true);
      expect(provider.favoriteCount, 1);
      expect(provider.favoriteCourses.first.code, 'MOB05');

      provider.toggleFavorite('MOB05');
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