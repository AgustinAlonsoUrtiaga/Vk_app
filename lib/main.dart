import 'package:flutter/material.dart';

import 'app.dart';
import 'keller_store_scope.dart';
import 'state/keller_store.dart';

void main() {
  runApp(
    KellerStoreScope(
      notifier: KellerStore(),
      child: const KellerApp(),
    ),
  );
}
