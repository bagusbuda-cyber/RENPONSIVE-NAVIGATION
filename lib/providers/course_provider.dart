import 'package:flutter/foundation.dart';
import '../core/constants.dart';
import '../models/course.dart';
import '../repositories/course_repository.dart';

class CourseProvider extends ChangeNotifier {
  final CourseRepository repository;

  CourseProvider(this.repository);

  // Identitas: 2415051064 - Made Bagus Buda Ariawan
  final String ownerInfo = '$studentId - $studentName';

  List<Course> courses = <Course>[];
  bool isLoading = false;
  String? error;

  final Set<String> _favorites = <String>{};

  Set<String> get favorites => Set.unmodifiable(_favorites);
  int get favoriteCount => _favorites.length;

  bool isFavorite(String code) => _favorites.contains(code);

  void toggleFavorite(String code) {
    if (_favorites.contains(code)) {
      _favorites.remove(code);
    } else {
      _favorites.add(code);
    }
    notifyListeners();
  }

  Future<void> loadCourses() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      // Delay singkat opsional agar indikator loading sempat terlihat saat diuji
      await Future<void>.delayed(const Duration(milliseconds: 500));
      courses = await repository.getCourses();
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}