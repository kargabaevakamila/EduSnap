import 'dart:convert';

import 'package:flutter/material.dart';

import '../pages/home_page/home_page_controller.dart';

String dateLabel(DateTime d) =>
    '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
Widget photoImage(String data, {double? height, double? width}) => ClipRRect(
  borderRadius: BorderRadius.circular(12),
  child: Image.memory(
    base64Decode(data),
    height: height,
    width: width,
    fit: BoxFit.cover,
    errorBuilder: (_, __, ___) => const Icon(Icons.broken_image_outlined),
  ),
);
Future<bool> confirmAction(
  BuildContext context,
  HomePageController c,
  String title,
  String body,
  String action, {
  String cancel = 'Cancel',
}) async =>
    await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(c.t(title)),
        content: Text(c.t(body)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(c.t(cancel)),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(c.t(action)),
          ),
        ],
      ),
    ) ??
    false;
Widget centeredContent(Widget child) => Center(
  child: ConstrainedBox(
    constraints: const BoxConstraints(maxWidth: 760),
    child: child,
  ),
);
