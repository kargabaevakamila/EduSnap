import '../../models/journal_entry.dart';
import '../home_page/home_page_controller.dart';

class DetailPageController {
  DetailPageController(this.journal, this.id);
  final HomePageController journal;
  final String id;
  JournalEntry? get entry => journal.byId(id);
  Future<void> delete() => journal.remove(id);
}
