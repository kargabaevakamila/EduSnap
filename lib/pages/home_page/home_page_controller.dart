import 'package:flutter/foundation.dart';

import '../../models/journal_entry.dart';
import '../../utils/journal_storage.dart';
import '../../utils/strings.dart';

class HomePageController extends ChangeNotifier {
  HomePageController(this.storage)
    : entries = storage.load(),
      chinese = storage.prefs.getString(JournalStorage.languageKey) == 'zh';
  final JournalStorage storage;
  List<JournalEntry> entries;
  bool chinese;
  String t(String text) => chinese ? translations[text] ?? text : text;
  JournalEntry? byId(String id) {
    for (final e in entries) {
      if (e.id == id) return e;
    }
    return null;
  }

  Future<void> initialize() => storage.save(entries);
  Future<void> upsert(JournalEntry entry) async {
    final updated = [...entries];
    final index = updated.indexWhere((e) => e.id == entry.id);
    if (index == -1) {
      updated.insert(0, entry);
    } else {
      updated[index] = entry;
    }
    await storage.save(updated);
    entries = updated;
    notifyListeners();
  }

  Future<void> remove(String id) async {
    final updated = entries.where((e) => e.id != id).toList();
    entries = updated;
    notifyListeners();
    await storage.save(updated);
  }

  Future<void> clear() async {
    await storage.save([]);
    entries = [];
    notifyListeners();
  }

  Future<void> setLanguage(bool value) async {
    await storage.prefs.setString(
      JournalStorage.languageKey,
      value ? 'zh' : 'en',
    );
    chinese = value;
    notifyListeners();
  }

  int get storageBytes => storage.size(entries);
}
