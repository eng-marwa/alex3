import 'package:alex3/constants/constants_app_data.dart';
import 'package:alex3/custom_dialog.dart';
import 'package:alex3/model/employee.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    double aspectRatio = 2 * width / height;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              childAspectRatio: aspectRatio,
            ),
            itemCount: employees.length,
            itemBuilder: (context, index) => InkWell(
              onTap: () => _viewBottomSheet(context, employees[index]),
              child: Card(
                elevation: 0,
                color: Colors.indigo[100],
                shadowColor: Colors.indigo[300],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: employees[index].imageUrl != null
                          ? NetworkImage(employees[index].imageUrl!)
                          : null,
                      child: employees[index].imageUrl == null
                          ? Text(employees[index].name[0])
                          : null,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      employees[index].name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      employees[index].position,
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _viewDialog(BuildContext context, Employee e) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Employee Details'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 40,
              backgroundImage: e.imageUrl != null
                  ? NetworkImage(e.imageUrl!)
                  : null,
              child: e.imageUrl == null ? Text(e.name[0]) : null,
            ),
            const SizedBox(height: 8),
            Text(
              e.name,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              e.position,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 4),
            Text(
              e.department,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            if (e.email != null)
              Text(
                'Email: ${e.email}',
                style: const TextStyle(fontSize: 14, color: Colors.blue),
              ),
            if (e.phoneNumber != null)
              Text(
                'Phone: ${e.phoneNumber}',
                style: const TextStyle(fontSize: 14, color: Colors.blue),
              ),
          ],
        ),
        contentPadding: EdgeInsets.zero,
        alignment: Alignment.center,
        // icon: Icon(Icons.account_box, size: 8, color: Colors.indigo[700]),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close', style: TextStyle(color: Colors.indigo[700])),
          ),
          TextButton(
            onPressed: () {},
            child: Text('Call', style: TextStyle(color: Colors.indigo[700])),
          ),
        ],
      ),
    );
  }

  void _viewCustomDialog(BuildContext context, Employee e) {
    showDialog(
      context: context,
      builder: (context) => CustomDialog(e: e),
    );
  }

  void _viewBottomSheet(BuildContext context, Employee e) {
    showModalBottomSheet(
      backgroundColor: Colors.grey[100],isDismissible: false,enableDrag: false,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      context: context,
      builder: (context) => Padding(
        padding: EdgeInsets.all(16),
        child: Container(
          width: double.infinity,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 40,
                backgroundImage: e.imageUrl != null
                    ? NetworkImage(e.imageUrl!)
                    : null,
                child: e.imageUrl == null ? Text(e.name[0]) : null,
              ),
              const SizedBox(height: 8),
              Text(
                e.name,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                e.position,
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 4),
              Text(
                e.department,
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),
              if (e.email != null)
                Text(
                  'Email: ${e.email}',
                  style: const TextStyle(fontSize: 14, color: Colors.blue),
                ),
              if (e.phoneNumber != null)
                Text(
                  'Phone: ${e.phoneNumber}',
                  style: const TextStyle(fontSize: 14, color: Colors.blue),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

//Dialogs type in Flutter:
/*
1. AlertDialog
2. SimpleDialog
3. BottomSheet
4. CustomDialog
5-AboutDialog
6. DatePickerDialog
7. TimePickerDialog
8. FullscreenDialog
 */
