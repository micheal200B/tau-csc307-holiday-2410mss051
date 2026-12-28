import 'package:flutter/material.dart';

import 'screens/profile_screen.dart';
import 'theme/app_theme.dart';

void main() => runApp(const StudentIdApp());

class StudentIdApp extends StatefulWidget {
  const StudentIdApp({super.key});

  @override
  State<StudentIdApp> createState() => _StudentIdAppState();
}

class _StudentIdAppState extends State<StudentIdApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Digital ID',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: ProfileScreen(onToggleTheme: _toggleTheme),
    );
  }
}
