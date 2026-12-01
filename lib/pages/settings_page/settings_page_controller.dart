import '../home_page/home_page_controller.dart';

class SettingsPageController {
  SettingsPageController(this.journal);
  final HomePageController journal;
  String get storageLabel {
    final kb = (journal.storageBytes / 1024).toStringAsFixed(1);
    return journal.chinese ? '已使用 $kb KB' : '$kb KB used';
  }

  Future<void> clear() => journal.clear();
  Future<void> setLanguage(bool chinese) => journal.setLanguage(chinese);
}
