import 'package:alex3/button_style.dart';
import 'package:alex3/model/course.dart';
import 'package:alex3/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

class EditCourseFormSheet extends StatefulWidget {
  const EditCourseFormSheet({
    super.key,
    required this.course,
    required this.onCourseUpdated,
  });

  final Course course;
  final Function(Course course) onCourseUpdated;

  @override
  State<EditCourseFormSheet> createState() => _EditCourseFormSheetState();
}

class _EditCourseFormSheetState extends State<EditCourseFormSheet> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController courseNameController = TextEditingController();
  final TextEditingController courseDescriptionController =
      TextEditingController();
  final TextEditingController courseDurationController =
      TextEditingController();
  final TextEditingController coursePriceController = TextEditingController();

  @override
  void initState() {
    courseNameController.text = widget.course.name;
    courseDescriptionController.text = widget.course.description;
    courseDurationController.text = widget.course.duration.toString();
    coursePriceController.text = widget.course.price.toString();
    super.initState();
  }

  @override
  void dispose() {
    courseNameController.dispose();
    courseDescriptionController.dispose();
    courseDurationController.dispose();
    coursePriceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16),
      child: Form(
        key: formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomTextField(
              label: 'Course Name',
              controller: courseNameController,
            ),
            SizedBox(height: 8),
            CustomTextField(
              label: 'Course Description',
              controller: courseDescriptionController,
            ),
            SizedBox(height: 8),
            CustomTextField(
              label: 'Course Duration',
              controller: courseDurationController,
            ),
            SizedBox(height: 8),
            CustomTextField(
              label: 'Course Price',
              controller: coursePriceController,
            ),
            SizedBox(height: 30),
            OutlinedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Course newCourse = widget.course.copyWith(
                    name: courseNameController.text,
                    description: courseDescriptionController.text,
                    duration: int.tryParse(courseDurationController.text) ?? 0,
                    price: double.tryParse(coursePriceController.text) ?? 0.0,
                  );

                  widget.onCourseUpdated(newCourse);
                  Navigator.pop(context);

                }
              },
              style: AppButtonStyles.primaryButtonStyle,
              child: Text('Update Course'),
            ),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
