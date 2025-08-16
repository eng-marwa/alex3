import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<String> items = ['Previous', 'Current', 'Next'];

  Set<String> selected = {'Current'};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SegmentedButton(
         showSelectedIcon: true,
          selectedIcon: Icon(Icons.check, color: Colors.green),
          segments: items
              .map((e) => ButtonSegment(value: e, label: Text(e)))
              .toList(),
          selected: selected,
          onSelectionChanged: (selectedSet) {
            setState(() {
              selected = selectedSet.toSet();
            });
          },
        ),
      ),
    );
  }
}
