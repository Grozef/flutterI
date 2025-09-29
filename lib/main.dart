import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/new_inspection_screen.dart';
import 'screens/inspection_history_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Field Inspection',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomeScreen(), // Default Page
      routes: {
        '/new-inspection': (context) => NewInspectionScreen(),
        '/history': (context) => InspectionHistoryScreen(),
      },
    );
  }
}
