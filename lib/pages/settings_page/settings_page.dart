import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../components/journal_widgets.dart';
import '../home_page/home_page_controller.dart';
import 'settings_page_controller.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key, required this.journal});
  final HomePageController journal;
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late final Future<PackageInfo> info = PackageInfo.fromPlatform();
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.journal,
    builder: (context, _) {
      final j = widget.journal;
      final c = SettingsPageController(j);
      return Scaffold(
        appBar: AppBar(title: Text(j.t('Settings'))),
        body: centeredContent(
          ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        j.t('Language'),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 12),
                      DropdownButton<bool>(
                        value: j.chinese,
                        isExpanded: true,
                        items: [
                          DropdownMenuItem(
                            value: false,
                            child: Text(j.t('English')),
                          ),
                          DropdownMenuItem(
                            value: true,
                            child: Text(j.t('Traditional Chinese')),
                          ),
                        ],
                        onChanged: (v) {
                          if (v != null) c.setLanguage(v);
                        },
                      ),
                    ],
                  ),
                ),
              ),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.storage_outlined),
                  title: Text(j.t('Storage usage')),
                  subtitle: Text(c.storageLabel),
                ),
              ),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.delete_forever_outlined),
                  title: Text(j.t('Clear all data')),
                  onTap: () async {
                    if (!await confirmAction(
                      context,
                      j,
                      'Clear all data',
                      'Clear journal entries and photos?',
                      'Continue',
                    ))
                      return;
                    if (!context.mounted) return;
                    if (!await confirmAction(
                      context,
                      j,
                      'Are you absolutely sure?',
                      'This cannot be undone.',
                      'Clear',
                    ))
                      return;
                    await c.clear();
                    if (context.mounted)
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(j.t('All journal data cleared.')),
                        ),
                      );
                  },
                ),
              ),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: Text(j.t('App version')),
                  subtitle: FutureBuilder<PackageInfo>(
                    future: info,
                    builder: (context, snapshot) {
                      final p = snapshot.data;
                      return Text(
                        p == null
                            ? '1.0.1 (${j.t('Build')} 2)'
                            : '${p.version} (${j.t('Build')} ${p.buildNumber})',
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
