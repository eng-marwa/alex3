import 'package:alex3/model/course.dart';
import 'package:alex3/widgets/edit_course_form_sheet.dart';
import 'package:flutter/material.dart';

class CourseTable extends StatefulWidget {
  const CourseTable({
    super.key,
    required this.selectedCourses,
    required this.whenItemRemoved,
  });

  final Set<Course> selectedCourses;
  final Function(Course course) whenItemRemoved;

  @override
  State<CourseTable> createState() => _CourseTableState();
}

class _CourseTableState extends State<CourseTable> {
  List<DataColumn> columns = [
    const DataColumn(label: Text('Name')),
    const DataColumn(label: Text('Duration')),
    const DataColumn(label: Text('Price')),
    const DataColumn(label: Text('')),
    const DataColumn(label: Text('')),
  ];
  double totalPrice = 0.0;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columns: columns,
        rows: widget.selectedCourses
            .map(
              (e) => DataRow(
                cells: [
                  DataCell(Text(e.name)),
                  DataCell(Text('${e.duration} hours')),
                  DataCell(Text('\$${e.price}')),
                  DataCell(
                    IconButton(
                      onPressed: () {
                        setState(() {
                          widget.selectedCourses.remove(e);
                          widget.whenItemRemoved(e);
                        });
                      },
                      icon: Icon(Icons.delete, color: Colors.red),
                    ),
                  ),
                  DataCell(
                    IconButton(
                      onPressed: () => showModalBottomSheet(
                        context: context,
                        builder: (context) => EditCourseFormSheet(
                          course: e,
                          onCourseUpdated: (course) {
                            setState(() {
                              widget.whenItemRemoved(e);
                              widget.selectedCourses.remove(e);
                              widget.selectedCourses.add(course);
                            });
                          },
                        ),
                      ),
                      icon: Icon(Icons.edit, color: Colors.green),
                    ),
                  ),
                ],
              ),
            )
            .toList(),
      ),
    );
  }
}
