import 'package:flutter/material.dart';

import '../../components/journal_widgets.dart';
import '../../models/journal_entry.dart';
import '../home_page/home_page_controller.dart';
import '../add_page/add_page.dart';
import 'detail_page_controller.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.journal, required this.id});
  final HomePageController journal;
  final String id;
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: journal,
    builder: (context, _) {
      final c = DetailPageController(journal, id);
      final JournalEntry? e = c.entry;
      if (e == null) return const Scaffold(body: SizedBox.shrink());
      return Scaffold(
        appBar: AppBar(
          title: Text(journal.t('Entry details')),
          actions: [
            IconButton(
              tooltip: journal.t('Edit'),
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddPage(journal: journal, entry: e),
                ),
              ),
            ),
            IconButton(
              tooltip: journal.t('Delete'),
              icon: const Icon(Icons.delete_outline),
              onPressed: () async {
                if (await confirmAction(
                  context,
                  journal,
                  'Delete entry?',
                  'This entry will be permanently deleted.',
                  'Delete',
                )) {
                  await c.delete();
                  if (context.mounted) Navigator.pop(context);
                }
              },
            ),
          ],
        ),
        body: centeredContent(
          ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                dateLabel(e.date),
                style: Theme.of(context).textTheme.labelLarge,
              ),
              const SizedBox(height: 12),
              Text(
                e.title,
                style: Theme.of(context).textTheme.headlineMedium
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Text(e.notes, style: Theme.of(context).textTheme.bodyLarge),
              const SizedBox(height: 20),
              for (final p in e.photos)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: photoImage(p, height: 260, width: double.infinity),
                ),
            ],
          ),
        ),
      );
    },
  );
}
