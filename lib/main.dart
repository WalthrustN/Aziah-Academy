import 'package:flutter/material.dart';

import 'progress.dart';
import 'screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Progress.instance.load();
  runApp(const AziahAcademyApp());
}

class AziahAcademyApp extends StatelessWidget {
  const AziahAcademyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aziah Academy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF7C4DFF)),
        scaffoldBackgroundColor: const Color(0xFFFFF8E7),
      ),
      home: const HomeScreen(),
    );
  }
}
