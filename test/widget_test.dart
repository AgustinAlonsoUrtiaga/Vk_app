import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:keller_app/app.dart';
import 'package:keller_app/data/keller_repository.dart';
import 'package:keller_app/keller_store_scope.dart';
import 'package:keller_app/state/keller_store.dart';

void main() {
  setUpAll(() async {
    await Supabase.initialize(
      url: 'https://fake.supabase.co',
      anonKey: 'fake-key-for-test',
    );
  });

  testWidgets('App shows Keller Refill title', (WidgetTester tester) async {
    final store = KellerStore(
      KellerRepository(Supabase.instance.client),
    );
    await tester.pumpWidget(
      KellerStoreScope(
        notifier: store,
        child: const KellerApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Keller Refill'), findsOneWidget);
  });
}
