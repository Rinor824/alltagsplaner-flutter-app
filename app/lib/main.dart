import 'package:alltagsplaner/navigation.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const AlltagsplanerApp());
}

class AlltagsplanerApp extends StatelessWidget {
  const AlltagsplanerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FairTask',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2F6F6B),
        ),
      ),
      home: const MainNavigation(),
    );
  }
}