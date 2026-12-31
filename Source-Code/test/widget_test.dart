import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:colora/app.dart';
import 'package:colora/services/collection_store.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('App opens the color encyclopedia and switches to learning', (
    tester,
  ) async {
    final store = await CollectionStore.create();
    await tester.pumpWidget(ColoraApp(store: store));
    await tester.pumpAndSettle();

    expect(find.text('World Color Encyclopedia'), findsOneWidget);
    expect(find.text('Ultramarine'), findsOneWidget);

    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();
    expect(find.text('Learn through art'), findsOneWidget);
    expect(find.text('Art coloring types'), findsOneWidget);
  });

  testWidgets('Color detail can save a color to the collection', (
    tester,
  ) async {
    final store = await CollectionStore.create();
    await tester.pumpWidget(ColoraApp(store: store));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Ultramarine').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ultramarine').first);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Save color'));
    await tester.pumpAndSettle();

    expect(store.isColorSaved('ultramarine'), isTrue);
    expect(find.byTooltip('Remove from saved colors'), findsOneWidget);
  });
}
