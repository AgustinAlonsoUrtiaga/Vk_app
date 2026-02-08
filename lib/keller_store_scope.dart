import 'package:flutter/material.dart';

import 'state/keller_store.dart';

/// Provee el [KellerStore] a toda la app vía [InheritedNotifier].
class KellerStoreScope extends InheritedNotifier<KellerStore> {
  const KellerStoreScope({
    super.key,
    required super.notifier,
    required super.child,
  });

  static KellerStore of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<KellerStoreScope>();
    assert(scope != null, 'KellerStoreScope not found');
    return scope!.notifier!;
  }
}
