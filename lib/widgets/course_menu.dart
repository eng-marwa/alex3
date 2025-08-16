import 'package:alex3/constants/constants_app_data.dart';
import 'package:alex3/model/course.dart';
import 'package:flutter/material.dart';

class CourseMenu extends StatefulWidget {
  const CourseMenu({super.key, required this.onCourseSelected});

  final Function(Course? value) onCourseSelected;

  @override
  State<CourseMenu> createState() => _CourseMenuState();
}

class _CourseMenuState extends State<CourseMenu> {
  Course? selectedCourse;

  @override
  Widget build(BuildContext context) {
    return DropdownButton<Course>(
      isExpanded: true,
      value: selectedCourse,
      items: courses
          .map((e) => DropdownMenuItem(value: e, child: Text(e.name)))
          .toList(),
      onChanged: (value) {
        setState(() {
          selectedCourse = value;
        });
        widget.onCourseSelected(value);
      }
    );
  }
}
