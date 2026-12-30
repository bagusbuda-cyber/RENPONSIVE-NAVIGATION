import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/constants.dart';
import '../providers/course_provider.dart';
import 'courses_page.dart';
import 'favorites_page.dart';
import 'home_page.dart';
import 'profile_page.dart';

class ResponsiveShell extends StatefulWidget {
  const ResponsiveShell({super.key});

  @override
  State<ResponsiveShell> createState() => _ResponsiveShellState();
}

class _ResponsiveShellState extends State<ResponsiveShell> {
  int _selectedIndex = 0;
  final List<String> _feedbacks = <String>[];

  void _addFeedback(String entry) {
    setState(() => _feedbacks.insert(0, entry));
  }

  Widget _favoriteIcon(int count) {
    return Badge.count(
      count: count,
      isLabelVisible: count > 0,
      child: const Icon(Icons.favorite),
    );
  }

  NavigationBar _buildNavBar(int favCount) {
    return NavigationBar(
      selectedIndex: _selectedIndex,
      onDestinationSelected: (i) => setState(() => _selectedIndex = i),
      destinations: [
        const NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
        const NavigationDestination(icon: Icon(Icons.school), label: 'Courses'),
        NavigationDestination(icon: _favoriteIcon(favCount), label: 'Favorites'),
        const NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
      ],
    );
  }

  NavigationRail _buildNavRail(int favCount) {
    return NavigationRail(
      selectedIndex: _selectedIndex,
      onDestinationSelected: (i) => setState(() => _selectedIndex = i),
      labelType: NavigationRailLabelType.all,
      destinations: [
        const NavigationRailDestination(
          icon: Icon(Icons.home),
          label: Text('Home'),
        ),
        const NavigationRailDestination(
          icon: Icon(Icons.school),
          label: Text('Courses'),
        ),
        NavigationRailDestination(
          icon: _favoriteIcon(favCount),
          label: const Text('Favorites'),
        ),
        const NavigationRailDestination(
          icon: Icon(Icons.person),
          label: Text('Profile'),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final favCount = context.watch<CourseProvider>().favoriteCount;

    final pages = <Widget>[
      HomePage(
        feedbackCount: _feedbacks.length,
        onOpenCourses: () => setState(() => _selectedIndex = 1),
        onOpenFavorites: () => setState(() => _selectedIndex = 2),
      ),
      const CoursesPage(),
      const FavoritesPage(),
      ProfilePage(
        feedbacks: _feedbacks,
        onSubmitFeedback: _addFeedback,
      ),
    ];

    const titles = ['Course Explorer v2', 'Courses', 'Favorites', 'Profile'];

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
            bottomNavigationBar: _buildNavBar(favCount),
          );
        }

        return Scaffold(
          appBar: appBar,
          body: Row(
            children: [
              _buildNavRail(favCount),
              const VerticalDivider(width: 1),
              Expanded(child: pages[_selectedIndex]),
            ],
          ),
        );
      },
    );
  }
}