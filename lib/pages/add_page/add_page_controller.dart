import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../models/journal_entry.dart';
import '../home_page/home_page_controller.dart';

class AddPageController {
  AddPageController(this.journal, this.original)
    : title = TextEditingController(text: original?.title ?? ''),
      notes = TextEditingController(text: original?.notes ?? ''),
      photos = [...?original?.photos];
  final HomePageController journal;
  final JournalEntry? original;
  final TextEditingController title, notes;
  final List<String> photos;
  bool get dirty =>
      title.text != (original?.title ?? '') ||
      notes.text != (original?.notes ?? '') ||
      photos.join(',') != (original?.photos ?? []).join(',');
  Future<void> pick(ImageSource source) async {
    final image = await ImagePicker().pickImage(
      source: source,
      maxWidth: 900,
      maxHeight: 900,
      imageQuality: 65,
    );
    if (image != null) photos.add(base64Encode(await image.readAsBytes()));
  }

  Future<void> save() => journal.upsert(
    JournalEntry(
      id: original?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      title: title.text.trim(),
      notes: notes.text.trim(),
      date: original?.date ?? DateTime.now(),
      photos: List.of(photos),
    ),
  );
  void dispose() {
    title.dispose();
    notes.dispose();
  }
}
