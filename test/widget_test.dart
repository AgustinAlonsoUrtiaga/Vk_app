import 'package:flutter_test/flutter_test.dart';

import 'package:keller_app/app.dart';
import 'package:keller_app/keller_store_scope.dart';
import 'package:keller_app/state/keller_store.dart';

void main() {
  testWidgets('App shows Keller Refill title', (WidgetTester tester) async {
    await tester.pumpWidget(
      KellerStoreScope(
        notifier: KellerStore(),
        child: const KellerApp(),
      ),
    );
    expect(find.text('Keller Refill'), findsOneWidget);
  });
}
