import 'package:flutter/material.dart';
import 'package:widget_dasar/belajar_listview.dart';
import 'package:widget_dasar/dashboard_ui.dart';
import 'package:widget_dasar/drawer.dart';
import 'package:widget_dasar/home_page.dart';
import 'package:widget_dasar/pages/anime_page.dart';
import 'package:widget_dasar/pages/weather.dart';
import 'package:widget_dasar/pages/weather_update.dart';
import 'package:widget_dasar/settings_ui.dart';
import 'package:widget_dasar/widget_animation.dart';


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
      initialRoute: "/",
      routes: {
        "/": (context) => DrawerPage(),
        "/home": (context) => HomePage(), //route:context
        "/cashier": (context) => CashierPage(),
        "/dashboard": (context) => DashboardUiPage(),
        "/settings": (context) => SettingsUi(),
        "/animation": (context) => AnimationPage(),
        "/weather": (context) => WeatherPage(),
        "/weather_update": (context) => WeatherUpdatePage(),
        "/animeAPI": (context) => AnimePage(),
        
      },
    );
  }
}