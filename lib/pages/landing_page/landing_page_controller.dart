import 'package:flutter/material.dart';

import '../home_page/home_page.dart';
import '../home_page/home_page_controller.dart';

class LandingPageController {
  void start(BuildContext context, HomePageController journal) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => HomePage(controller: journal)),
    );
  }
}
