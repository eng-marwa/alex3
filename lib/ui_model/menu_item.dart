import 'package:flutter/cupertino.dart';

class MenuItem{
  int id;
  final String title;
  final IconData icon;
  final Widget? page;

  MenuItem({
    required this.id,
    required this.title,
    required this.icon,
    this.page,
  });
}