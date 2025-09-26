
import 'package:flutter/material.dart';
import 'contact_list.dart';
class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Live Test',
      home: ContactList(),
    );
  }
}
