import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:nullref_inflation/main.dart' as app;

/// Starts the real app, with its SQLite catalog, on a device. No API needs to
/// be running: the catalog sync then fails and says so.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('starts, opens the catalog and reports a failed sync', (
    tester,
  ) async {
    await app.main();
    await tester.pumpAndSettle();
    expect(find.text('Photograph the shelf tag'), findsOneWidget);
    expect(find.text('Shelf tag barcode'), findsOneWidget);
    // No API is running, so the line at the top says so.
    expect(find.byKey(const Key('offline')), findsOneWidget);

    await tester.tap(find.text('Products'));
    // The sync's request may still be waiting for its timeout.
    for (var i = 0; i < 60; i++) {
      await tester.pump(const Duration(seconds: 1));
      if (find.textContaining('Could not update').evaluate().isNotEmpty ||
          find.textContaining('updated').evaluate().isNotEmpty) {
        break;
      }
    }
    expect(find.byTooltip('Refresh product list'), findsOneWidget);
    expect(
      find.textContaining('Could not update the product list'),
      findsOneWidget,
    );
  });
}
