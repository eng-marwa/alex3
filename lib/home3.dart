import 'package:alex3/ui_model/ui_constants.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        backgroundColor: Colors.indigo[100],
        child: Column(
          children: [
            Container(width: double.infinity,height: 200,
              decoration: BoxDecoration(
                backgroundBlendMode: BlendMode.clear,
                color: Colors.indigo[300],
                image: DecorationImage(
                  image: NetworkImage(
                    'https://thumbs.dreamstime.com/b/incredibly-beautiful-sunset-sun-lake-sunrise-landscape-panorama-nature-sky-amazing-colorful-clouds-fantasy-design-115177001.jpg',
                  ),
                  fit: BoxFit.cover
                ),
              ),
              child: Column(mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundImage: NetworkImage(
                      'https://wallpapers.com/images/featured/cool-profile-picture-87h46gcobjl5e4xu.webp',
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Marwa Talaat',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'marwa@gmail.com',
                    style: TextStyle(fontSize: 14, color: Colors.white),
                  ),
                ],
              ),
            ),
            ListView.separated(
              separatorBuilder: (context, index) =>
                  index == 4 ? Divider(color: Colors.white70) : SizedBox(),
              shrinkWrap: true,
              itemCount: items.length,
              itemBuilder: (context, index) => ListTile(
                selected: items[index].id == selectedIndex,
                selectedColor: Colors.white,
                onTap: () {
                  setState(() {
                    items[index].id = index;
                    selectedIndex = index;
                  });
                  Navigator.pop(context); // Close the drawer after selection
                },
                title: Text(items[index].title),
                leading: Icon(items[index].icon),
              ),
            ),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.indigo[300],
        title: Text('Alex App'),
      ),
      body: items[selectedIndex].page,
    );
  }
}
