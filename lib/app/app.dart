import 'package:flutter/material.dart';
import '../features/projects/projects_screen.dart';

class FensterApp extends StatelessWidget {
  const FensterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FensterPro',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      home: const ProjectsScreen(),
    );
  }
}