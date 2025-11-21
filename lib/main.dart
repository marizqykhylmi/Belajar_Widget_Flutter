import 'package:flutter/material.dart';
import 'package:widget_dasar/dashboard_ui.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Widget Dasar Flutter',
      debugShowCheckedModeBanner: false,
      home: DashboardUiPage(),
    );
  }
}