import '../models/course_item.dart';

const List<CourseItem> initialCourses = [
  CourseItem(
    code: 'MOB01',
    title: 'Dart Fundamentals',
    credits: 3,
    status: 'Done',
    summary: 'Tipe data, koleksi, null safety, dan async dasar.',
  ),
  CourseItem(
    code: 'MOB02',
    title: 'Flutter UI Basics',
    credits: 3,
    status: 'Done',
    summary: 'Widget composition, theme, dan tata letak dasar.',
  ),
  CourseItem(
    code: 'MOB03',
    title: 'Local JSON & Assets',
    credits: 2,
    status: 'Done',
    summary: 'Parsing data terstruktur dan aset lokal aplikasi.',
  ),
  CourseItem(
    code: 'MOB04',
    title: 'Responsive Layout',
    credits: 3,
    status: 'Active',
    summary: 'Constraints, MediaQuery, LayoutBuilder, dan breakpoint.',
  ),
  CourseItem(
    code: 'MOB05',
    title: 'Navigation Stack',
    credits: 3,
    status: 'Planned',
    summary: 'Push, pop, passing data, dan returning result.',
  ),
  CourseItem(
    code: 'MOB06',
    title: 'User Interaction',
    credits: 3,
    status: 'Planned',
    summary: 'InkWell, GestureDetector, Form validation, dan feedback.',
  ),
];