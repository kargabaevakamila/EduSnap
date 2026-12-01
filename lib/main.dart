import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'pages/home_page/home_page_controller.dart';
import 'pages/landing_page/landing_page.dart';
import 'utils/journal_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final controller = HomePageController(JournalStorage(prefs));
  await controller.initialize();
  runApp(EduSnapApp(controller: controller));
}

class EduSnapApp extends StatelessWidget {
  const EduSnapApp({super.key, required this.controller});
  final HomePageController controller;
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'EduSnap',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF167D79)),
      scaffoldBackgroundColor: const Color(0xFFF6FAF8),
    ),
    home: LandingPage(journal: controller),
  );
}
