import 'package:ai_tools_hub/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Home screen shows title and tool cards',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const AiToolsApp());
    await tester.pumpAndSettle();

    // App title in the AppBar.
    expect(find.text('أدوات الذكاء الاصطناعي'), findsOneWidget);

    // Search box is present.
    expect(find.text('ابحث عن أداة...'), findsOneWidget);

    // At least one tool card is visible (Arabic + English names).
    expect(find.text('موس'), findsOneWidget);
    expect(find.text('Muse'), findsOneWidget);
    expect(find.text('ChatGPT'), findsOneWidget);

    // Category chips are present (scroll the chip row to reveal them).
    expect(find.text('الكل'), findsOneWidget);
    expect(find.text('المفضلة'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('توليد صور'),
      200,
      scrollable: find.byType(Scrollable).at(1),
    );
    expect(find.text('توليد صور'), findsOneWidget);

    // Notes on restricted tools are shown (scroll the grid down to reveal).
    await tester.scrollUntilVisible(
      find.text('بالدعوة فقط'),
      500,
      scrollable: find.byType(Scrollable).at(2),
    );
    expect(find.text('بالدعوة فقط'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('مقفولة حالياً'),
      500,
      scrollable: find.byType(Scrollable).at(2),
    );
    expect(find.text('مقفولة حالياً'), findsOneWidget);
  });

  testWidgets('Language toggle switches UI to English',
      (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const AiToolsApp());
    await tester.pumpAndSettle();

    // Default is Arabic.
    expect(find.text('أدوات الذكاء الاصطناعي'), findsOneWidget);

    // Switch to English.
    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();

    expect(find.text('AI Tools'), findsOneWidget);
    expect(find.text('Search for a tool...'), findsOneWidget);
    expect(find.text('Favorites'), findsOneWidget);

    // Switch back to Arabic.
    await tester.tap(find.text('عربي'));
    await tester.pumpAndSettle();

    expect(find.text('أدوات الذكاء الاصطناعي'), findsOneWidget);
  });
}
