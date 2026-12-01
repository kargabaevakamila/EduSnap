import 'package:flutter/material.dart';

import '../../components/journal_widgets.dart';
import '../add_page/add_page.dart';
import '../detail_page/detail_page.dart';
import '../settings_page/settings_page.dart';
import 'home_page_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.controller});
  final HomePageController controller;
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: controller,
    builder: (context, _) {
      final c = controller;
      return Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              Image.asset('assets/logo.png', width: 32, height: 32),
              const SizedBox(width: 10),
              const Text('EduSnap'),
            ],
          ),
          actions: [
            IconButton(
              tooltip: c.t('Settings'),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SettingsPage(journal: c)),
              ),
              icon: const Icon(Icons.settings_outlined),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddPage(journal: c)),
          ),
          icon: const Icon(Icons.add),
          label: Text(c.t('New entry')),
        ),
        body: SafeArea(
          child: centeredContent(
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        c.t('My journal'),
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      Text(c.t('Your everyday learning, remembered.')),
                      const SizedBox(height: 8),
                      Text(
                        '${c.entries.length} ${c.t('entries')}',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: c.entries.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.menu_book_outlined, size: 56),
                              const SizedBox(height: 12),
                              Text(c.t('No entries yet')),
                              Text(c.t('Start by adding your first entry.')),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                          itemCount: c.entries.length,
                          itemBuilder: (context, i) {
                            final e = c.entries[i];
                            return Dismissible(
                              key: ValueKey(e.id),
                              direction: DismissDirection.endToStart,
                              background: Container(
                                alignment: Alignment.centerRight,
                                padding: const EdgeInsets.all(20),
                                color: Colors.red.shade700,
                                child: const Icon(
                                  Icons.delete,
                                  color: Colors.white,
                                ),
                              ),
                              confirmDismiss: (_) => confirmAction(
                                context,
                                c,
                                'Delete entry?',
                                'This entry will be permanently deleted.',
                                'Delete',
                              ),
                              onDismissed: (_) {
                                c.remove(e.id);
                              },
                              child: Card(
                                child: ListTile(
                                  contentPadding: const EdgeInsets.all(16),
                                  leading: e.photos.isEmpty
                                      ? const CircleAvatar(
                                          child: Icon(Icons.menu_book_outlined),
                                        )
                                      : photoImage(
                                          e.photos.first,
                                          width: 52,
                                          height: 52,
                                        ),
                                  title: Text(
                                    e.title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  subtitle: Text(
                                    '${dateLabel(e.date)}\n${e.notes}',
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  trailing: const Icon(Icons.chevron_right),
                                  onTap: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          DetailPage(journal: c, id: e.id),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}
