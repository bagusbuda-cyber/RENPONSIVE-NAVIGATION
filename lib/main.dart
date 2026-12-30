import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/constants.dart';
import 'providers/course_provider.dart';
import 'screens/responsive_shell.dart';
import 'repositories/course_repository.dart';
import 'services/course_api_service.dart';

void main() {
  final courseRepository = CourseRepository(CourseApiService(apiBaseUrl));
  runApp(
    ChangeNotifierProvider(
      create: (_) => CourseProvider(courseRepository)..loadCourses(),
      child: const CourseExplorerApp(), // sesuaikan jika nama class app-mu MyApp
    ),
  );
}

class CourseExplorerApp extends StatelessWidget {
  const CourseExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Course Explorer - $studentId',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const ResponsiveShell(),
    );
  }
}