import 'package:flutter/foundation.dart';

import '../models/keller_item.dart';

/// Store en memoria para la app (mock). Luego se reemplazará por Supabase.
class KellerStore extends ChangeNotifier {
  KellerStore() {
    _loadMocks();
  }

  final List<KellerItem> _items = [];

  List<KellerItem> get kellerItems => List.unmodifiable(_items);

  /// Ítems listos para rellenar (soldCount >= qtyKeller).
  List<KellerItem> get refillNow =>
      _items.where((e) => e.isRefillReady).toList();

  int get totalItems => _items.length;
  int get refillReadyCount => _items.where((e) => e.isRefillReady).length;
  int get itemsWithSales => _items.where((e) => e.soldCount > 0).length;

  void _loadMocks() {
    _items.clear();
    final now = DateTime.now();
    _items.addAll([
      KellerItem(
        ean: '4001686313521',
        name: 'Leche entera 1L',
        qtyKeller: 6,
        soldCount: 6,
        createdAt: now.subtract(const Duration(days: 2)),
      ),
      KellerItem(
        ean: '7610848061234',
        name: 'Yogur natural 500g',
        qtyKeller: 4,
        soldCount: 3,
        createdAt: now.subtract(const Duration(days: 1)),
      ),
      KellerItem(
        ean: '3017620422003',
        name: 'Agua mineral 1.5L',
        qtyKeller: 12,
        soldCount: 12,
        createdAt: now.subtract(const Duration(days: 3)),
      ),
      KellerItem(
        ean: '8710448140123',
        name: 'Café molido 250g',
        qtyKeller: 2,
        soldCount: 0,
        createdAt: now,
      ),
      KellerItem(
        ean: '5900512345678',
        name: 'Mermelada fresa 340g',
        qtyKeller: 5,
        soldCount: 5,
        createdAt: now.subtract(const Duration(days: 1)),
      ),
    ]);
  }

  /// Refresca mocks (reemplaza con datos iniciales).
  void refreshMocks() {
    _loadMocks();
    notifyListeners();
  }

  void addItem(KellerItem item) {
    final i = _items.indexWhere((e) => e.ean == item.ean);
    if (i >= 0) {
      _items[i] = item.copyWith(soldCount: 0, createdAt: DateTime.now());
    } else {
      _items.add(item);
    }
    notifyListeners();
  }

  void removeItem(String ean) {
    _items.removeWhere((e) => e.ean == ean);
    notifyListeners();
  }

  void incrementSale(String ean) {
    final i = _items.indexWhere((e) => e.ean == ean);
    if (i >= 0) {
      _items[i] = _items[i].copyWith(soldCount: _items[i].soldCount + 1);
      notifyListeners();
    }
  }

  /// Filtra por query (nombre o EAN).
  List<KellerItem> filteredKellerItems(String query, {bool onlyRefillReady = false}) {
    var list = _items;
    if (onlyRefillReady) {
      list = list.where((e) => e.isRefillReady).toList();
    }
    if (query.trim().isEmpty) return list;
    final q = query.trim().toLowerCase();
    return list.where((e) {
      return e.name.toLowerCase().contains(q) || e.ean.contains(q);
    }).toList();
  }
}
