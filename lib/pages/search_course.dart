import 'package:flutter/material.dart';

class SearchCourse extends StatefulWidget {
  const SearchCourse({super.key, required this.keyword});
  final String keyword;

  @override
  State<SearchCourse> createState() => _SearchCourseState();
}

class _SearchCourseState extends State<SearchCourse> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
