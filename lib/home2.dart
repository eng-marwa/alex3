import 'package:alex3/widgets/course_menu.dart';
import 'package:alex3/widgets/course_table.dart';
import 'package:alex3/model/course.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Course? selectedCourse;
  Set<Course> selectedCourses = {};
  double totalPrice = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(color: Colors.grey[100]),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total Courses',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  '${selectedCourses.length} ${selectedCourses.length == 1 ? 'course' : 'courses'}',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                Text(
                  '\$${totalPrice.toStringAsFixed(2)} USD',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            CourseMenu(
              onCourseSelected: (value) {
                setState(() {
                  selectedCourse = value;
                  selectedCourses.add(value!);
                  totalPrice += value.price;
                });
              },
            ),
            CourseTable(
              selectedCourses: selectedCourses,
              whenItemRemoved: (course) {
                setState(() {
                  selectedCourses.remove(course);
                  totalPrice -= course.price;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
