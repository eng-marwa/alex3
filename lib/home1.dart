import 'package:alex3/constants/constants_app_data.dart';
import 'package:alex3/model/course.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Course? selectedCourse;
  bool showCheckbox = false;
  Course? selectedValue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            DropdownButton<Course>(
              itemHeight: 60,
              menuMaxHeight: 350,
              selectedItemBuilder: (context) => courses
                  .map(
                    (e) => Container(
                      padding: const EdgeInsets.all(8),
                      child: ListTile(
                        minTileHeight: 48,
                        leading: Icon(Icons.read_more, color: Colors.blue),
                        textColor: Colors.indigo,
                        title: Text(
                          e.name,
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(e.description),
                      ),
                    ),
                  )
                  .toList(),
              value: selectedCourse,
              isExpanded: true,
              dropdownColor: Colors.yellow[100],
              elevation: 0,
              borderRadius: BorderRadius.circular(20),
              items: courses
                  .map(
                    (e) => DropdownMenuItem(
                      value: e,
                      child: ListTile(
                        leading: Icon(Icons.read_more),
                        title: Text(e.name),
                        subtitle: Text(e.description),
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                setState(() {
                  selectedCourse = value;
                });
              },
            ),

            Divider(color: Colors.grey),
            CheckboxListTile(
              value: showCheckbox,
              title: Text('Show/Hide'),
              onChanged: (value) {
                setState(() {
                  showCheckbox = value!;
                });
              },
            ),
            ListView.builder(
              shrinkWrap: true,
              itemCount: courses.length,
              itemBuilder: (context, index) => RadioListTile<Course>(
                title: Text(courses[index].name),
                value: courses[index],
                groupValue: selectedValue,
                onChanged: (value) {
                  setState(() {
                    selectedValue = value;
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
