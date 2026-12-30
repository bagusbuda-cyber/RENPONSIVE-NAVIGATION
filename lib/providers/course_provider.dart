import 'package:flutter/foundation.dart';
import '../core/constants.dart';
import '../models/course.dart';
import '../repositories/course_repository.dart';
import '../core/error_handler.dart';

class CourseProvider extends ChangeNotifier {
  final CourseRepository repository;

  CourseProvider(this.repository);

  // Identitas: 2415051064 - Made Bagus Buda Ariawan
  final String ownerInfo = '$studentId -$studentName';

  List<Course> courses = <Course>[];
  bool isLoading = false;
  String? error;
  String selectedStatus = 'all';

  final Set<String> _favorites = <String>{};

  Set<String> get favorites => Set.unmodifiable(_favorites);
  int get favoriteCount => _favorites.length;

  List<Course> get favoriteCourses =>
      courses.where((c) => _favorites.contains(c.code)).toList();

  int get totalCredits => courses.fold(0, (sum, c) => sum + c.credits);
  int get activeCount => courses.where((c) => c.status == 'active').length;
  int get doneCount => courses.where((c) => c.status == 'done').length;

  bool isFavorite(String code) => _favorites.contains(code);

  void toggleFavorite(String code) {
    if (_favorites.contains(code)) {
      _favorites.remove(code);
    } else {
      _favorites.add(code);
    }
    notifyListeners();
  }

  void clearFavorites() {
    _favorites.clear();
    notifyListeners();
  }

  void setStatusFilter(String status) {
    selectedStatus = status;
    notifyListeners();
  }

  List<Course> filterCourses(String query) {
    final q = query.trim().toLowerCase();
    return courses.where((course) {
      final matchesStatus =
          selectedStatus == 'all' || course.status == selectedStatus;
      final matchesQuery = q.isEmpty ||
          course.title.toLowerCase().contains(q) ||
          course.code.toLowerCase().contains(q);
      return matchesStatus && matchesQuery;
    }).toList();
  }
Future<void> loadCourses() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      courses = await repository.getCourses();
    } catch (e) {
      error = ErrorHandler.format(e);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<Course> createCourse(Course course) async {
    try {
      final created = await repository.createCourse(course);
      await loadCourses();
      return created;
    } catch (e) {
      throw Exception(ErrorHandler.format(e));
    }
  }

  Future<void> updateCourse(int id, Course course) async {
    try {
      await repository.updateCourse(id, course);
      await loadCourses();
    } catch (e) {
      throw Exception(ErrorHandler.format(e));
    }
  }

  Future<void> deleteCourse(int id) async {
    try {
      String? deletedCode;
      for (final c in courses) {
        if (c.id == id) {
          deletedCode = c.code;
          break;
        }
      }

      await repository.deleteCourse(id);

      if (deletedCode != null && isFavorite(deletedCode)) {
        toggleFavorite(deletedCode);
      }

      await loadCourses();
    } catch (e) {
      throw Exception(ErrorHandler.format(e));
    }
  }
}