import 'package:flutter/material.dart';

import 'model/employee.dart' show Employee;

class CustomDialog extends StatelessWidget {
  const CustomDialog({super.key, required this.e});

  final Employee e;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(top: 40, left: 16, right: 16, bottom: 16),
            margin: EdgeInsets.only(top: 5),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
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
                SizedBox(height: 8,),
                Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children: [
                  OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    child: const Text('Close'),
                  ),
                  Row(children: [
                    IconButton(onPressed: (){}, icon: Icon(Icons.call,color: Colors.green[700],)),
                    IconButton(onPressed: (){}, icon: Icon(Icons.message,color: Colors.red[700],)),
                  ],)
                ],)
              ],
            ),
          ),

          Positioned(
            top: -40,
            left: 0,
            right: 0,
            child: CircleAvatar(
              radius: 40,
              backgroundColor: Colors.indigo[100],
              child: e.imageUrl != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(35),
                      child: Image.network(e.imageUrl!),
                    )
                  : Text(e.name[0]),
            ),
          ),
        ],
      ),
    );
  }
}
