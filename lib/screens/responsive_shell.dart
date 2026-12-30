import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../data/courses_data.dart';
import 'courses_page.dart';
import 'home_page.dart';
import 'profile_page.dart';
import 'favorites_page.dart';
import '../providers/course_provider.dart';
import 'package:provider/provider.dart';

class ResponsiveShell extends StatefulWidget {
  const ResponsiveShell({super.key});

  @override
  State<ResponsiveShell> createState() => _ResponsiveShellState();
}

class _ResponsiveShellState extends State<ResponsiveShell> {
  int _selectedIndex = 0;
  final Set<String> _favorites = <String>{};
  final List<String> _feedbacks = <String>[];

  void _toggleFavorite(String code) {
    setState(() {
      if (_favorites.contains(code)) {
        _favorites.remove(code);
      } else {
        _favorites.add(code);
      }
    });
  }

  void _addFeedback(String entry) {
    setState(() => _feedbacks.insert(0, entry));
  }

  NavigationBar _buildNavBar() {
    return NavigationBar(
      selectedIndex: _selectedIndex,
      onDestinationSelected: (i) => setState(() => _selectedIndex = i),
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
        NavigationDestination(icon: Icon(Icons.school), label: 'Courses'),
        NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
      ],
    );
  }

  NavigationRail _buildNavRail() {
    return NavigationRail(
      selectedIndex: _selectedIndex,
      onDestinationSelected: (i) => setState(() => _selectedIndex = i),
      labelType: NavigationRailLabelType.all,
      destinations: const [
        NavigationRailDestination(icon: Icon(Icons.home), label: Text('Home')),
        NavigationRailDestination(icon: Icon(Icons.school), label: Text('Courses')),
        NavigationRailDestination(icon: Icon(Icons.person), label: Text('Profile')),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {

    final courseProvider = context.watch<CourseProvider>();
    final pages = <Widget>[
      HomePage(
        totalCourses: initialCourses.length,
        favoriteCount: _favorites.length,
        feedbackCount: _feedbacks.length,
        onOpenCourses: () => setState(() => _selectedIndex = 1),
      ),
     
     
      const CoursesPage(),
      const FavoritesPage(),
      
      
      ProfilePage(
        feedbacks: _feedbacks,
        onSubmitFeedback: _addFeedback,
      ),
    ];

    const titles = ['Course Explorer', 'Courses', 'Profile'];

    return LayoutBuilder(
      builder: (context, constraints) {
        final isExpanded = constraints.maxWidth >= 840;
        final appBar = AppBar(
          title: Text('${titles[_selectedIndex]} • $studentId'),
        );

        if (!isExpanded) {
          return Scaffold(
            appBar: appBar,
            body: pages[_selectedIndex],
            bottomNavigationBar: _buildNavBar(),
          );
        }

        return Scaffold(
          appBar: appBar,
          body: Row(
            children: [
              _buildNavRail(),
              const VerticalDivider(width: 1),
              Expanded(child: pages[_selectedIndex]),
            ],
          ),
        );
      },
    );
  }
}