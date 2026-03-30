import 'package:flutter/material.dart';
import 'homePage.dart';

class telegramApp extends StatefulWidget {
  @override
  State<telegramApp> createState() => _telegramAppState();
}

class _telegramAppState extends State<telegramApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Telegram',

      themeMode: _themeMode,

      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.grey.shade100,
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
      ),

      home: HomePage(
        onToggleTheme: toggleTheme,
        themeMode: _themeMode,
      ),
    );
  }
}