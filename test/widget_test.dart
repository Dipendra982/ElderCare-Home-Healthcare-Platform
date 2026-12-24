import 'package:elderecare_app/app.dart';
import 'package:elderecare_app/pages/dashboard_page.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('app uses Open Sans as its global font', (tester) async {
    await tester.pumpWidget(const MyApp());

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.theme?.textTheme.bodyMedium?.fontFamily, 'OpenSans');
  });

  test('Open Sans font asset is bundled', () async {
    final font = await rootBundle.load('lib/assets/fonts/OpenSans-Regular.ttf');
    expect(font.lengthInBytes, greaterThan(0));
  });

  testWidgets('dashboard shows demo care data and switches sections', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));

    expect(find.text('Good morning, Dipendra'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Vitamin D'), 250);
    expect(find.text('Vitamin D'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);

    await tester.tap(find.text('Visits').last);
    await tester.pumpAndSettle();
    expect(find.text('Your visits'), findsOneWidget);

    await tester.tap(find.text('AI Care').last);
    await tester.pumpAndSettle();
    expect(find.text('How are you feeling today?'), findsOneWidget);

    await tester.tap(find.text('Records').last);
    await tester.pumpAndSettle();
    expect(find.text('Health records'), findsOneWidget);

    await tester.tap(find.text('Profile').last);
    await tester.pumpAndSettle();
    expect(find.text('Dipendra Sah'), findsOneWidget);

    await tester.tap(find.text('More').last);
    await tester.pumpAndSettle();
    expect(find.text('Support and app preferences'), findsOneWidget);
  });
}
