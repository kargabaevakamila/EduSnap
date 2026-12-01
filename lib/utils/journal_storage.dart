import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/journal_entry.dart';

class JournalStorage {
  JournalStorage(this.prefs);
  final SharedPreferences prefs;
  static const entriesKey = 'edusnap.entries';
  static const initializedKey = 'edusnap.initialized';
  static const languageKey = 'edusnap.language';
  List<JournalEntry> load() {
    final raw = prefs.getString(entriesKey);
    if (raw != null) {
      return (jsonDecode(raw) as List)
          .map(
            (e) => JournalEntry.fromJson(Map<String, dynamic>.from(e as Map)),
          )
          .toList();
    }
    if (prefs.getBool(initializedKey) == true) return [];
    final now = DateTime.now();
    return [
      JournalEntry(
        id: 'sample1',
        title: 'First day of class',
        notes: 'A new semester and a fresh notebook. Ready to learn!',
        date: now,
      ),
      JournalEntry(
        id: 'sample2',
        title: 'Library study session',
        notes: 'Reviewed my lecture notes and finished a practice exercise.',
        date: now.subtract(const Duration(days: 1)),
      ),
      JournalEntry(
        id: 'sample3',
        title: 'Campus walk',
        notes:
            'Took a short break and noticed the little things around campus.',
        date: now.subtract(const Duration(days: 2)),
      ),
    ];
  }

  String encode(List<JournalEntry> entries) =>
      jsonEncode(entries.map((e) => e.toJson()).toList());
  Future<void> save(List<JournalEntry> entries) async {
    if (entries.isEmpty) {
      await prefs.remove(entriesKey);
    } else {
      if (!await prefs.setString(entriesKey, encode(entries)))
        throw StateError('Storage failed');
    }
    await prefs.setBool(initializedKey, true);
  }

  int size(List<JournalEntry> entries) =>
      entries.isEmpty ? 0 : utf8.encode(encode(entries)).length;
}
