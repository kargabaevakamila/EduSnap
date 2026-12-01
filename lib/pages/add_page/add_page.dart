import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../components/journal_widgets.dart';
import '../../models/journal_entry.dart';
import '../home_page/home_page_controller.dart';
import 'add_page_controller.dart';

class AddPage extends StatefulWidget {
  const AddPage({super.key, required this.journal, this.entry});
  final HomePageController journal;
  final JournalEntry? entry;
  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  late final AddPageController c = AddPageController(
    widget.journal,
    widget.entry,
  );
  final form = GlobalKey<FormState>();
  bool busy = false, allowPop = false;
  HomePageController get j => widget.journal;
  @override
  void dispose() {
    c.dispose();
    super.dispose();
  }

  void exit() {
    setState(() => allowPop = true);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) Navigator.of(context).pop();
    });
  }

  Future<void> requestExit() async {
    if (busy) return;
    if (!c.dirty ||
        await confirmAction(
          context,
          j,
          'Discard changes?',
          'Your unsaved changes will be lost.',
          'Discard',
          cancel: 'Stay',
        )) {
      if (mounted) exit();
    }
  }

  Future<void> pick(ImageSource source) async {
    if (busy) return;
    setState(() => busy = true);
    try {
      await c.pick(source);
    } catch (_) {
      if (mounted)
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              j.t('Could not access photos. Check permissions or try Gallery.'),
            ),
          ),
        );
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> save() async {
    if (busy || !form.currentState!.validate()) return;
    setState(() => busy = true);
    try {
      await c.save();
      if (mounted) exit();
    } catch (_) {
      if (mounted) {
        setState(() => busy = false);
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(j.t('Could not save data.'))));
      }
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: allowPop,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop) requestExit();
    },
    child: Scaffold(
      appBar: AppBar(
        title: Text(j.t(widget.entry == null ? 'New entry' : 'Edit entry')),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: requestExit,
        ),
      ),
      body: centeredContent(
        Form(
          key: form,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              TextFormField(
                controller: c.title,
                decoration: InputDecoration(
                  labelText: j.t('Title'),
                  border: const OutlineInputBorder(),
                ),
                validator: (v) => v == null || v.trim().isEmpty
                    ? j.t('Required field')
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: c.notes,
                minLines: 5,
                maxLines: 10,
                decoration: InputDecoration(
                  labelText: j.t('Notes'),
                  alignLabelWithHint: true,
                  border: const OutlineInputBorder(),
                ),
                validator: (v) => v == null || v.trim().isEmpty
                    ? j.t('Required field')
                    : null,
              ),
              const SizedBox(height: 24),
              Text(
                j.t('Photos'),
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  OutlinedButton.icon(
                    onPressed: busy ? null : () => pick(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt_outlined),
                    label: Text(j.t('Camera')),
                  ),
                  OutlinedButton.icon(
                    onPressed: busy ? null : () => pick(ImageSource.gallery),
                    icon: const Icon(Icons.photo_library_outlined),
                    label: Text(j.t('Gallery')),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  for (var i = 0; i < c.photos.length; i++)
                    Stack(
                      children: [
                        photoImage(c.photos[i], width: 110, height: 110),
                        Positioned(
                          top: 0,
                          right: 0,
                          child: IconButton(
                            tooltip: j.t('Remove photo'),
                            style: IconButton.styleFrom(
                              backgroundColor: Colors.white,
                            ),
                            onPressed: () =>
                                setState(() => c.photos.removeAt(i)),
                            icon: const Icon(Icons.close, size: 18),
                          ),
                        ),
                      ],
                    ),
                ],
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: busy ? null : save,
                icon: const Icon(Icons.check),
                label: Text(j.t('Save')),
              ),
              if (busy)
                const Padding(
                  padding: EdgeInsets.all(10),
                  child: LinearProgressIndicator(),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}
