import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:edusnap/main.dart';
import 'package:edusnap/pages/home_page/home_page_controller.dart';
import 'package:edusnap/utils/journal_storage.dart';

void main() {
  testWidgets('Landing page opens journal', (tester) async {
    SharedPreferences.setMockInitialValues({});
    final c = HomePageController(
      JournalStorage(await SharedPreferences.getInstance()),
    );
    await tester.pumpWidget(EduSnapApp(controller: c));
    expect(find.text('EduSnap'), findsOneWidget);
    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();
    expect(find.text('My journal'), findsOneWidget);
    expect(find.text('First day of class'), findsOneWidget);
  });
}
