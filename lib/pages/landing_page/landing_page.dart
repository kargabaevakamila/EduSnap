import 'package:flutter/material.dart';

import '../home_page/home_page_controller.dart';
import 'landing_page_controller.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key, required this.journal});
  final HomePageController journal;
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/logo.png', width: 110, height: 110),
              const SizedBox(height: 24),
              Text(
                'EduSnap',
                style: Theme.of(context).textTheme.displayMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Text(
                journal.t('Capture your learning journey'),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(
                journal.t('A little memory from every day.'),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 36),
              FilledButton.icon(
                onPressed: () =>
                    LandingPageController().start(context, journal),
                icon: const Icon(Icons.arrow_forward),
                label: Text(journal.t('Get started')),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
