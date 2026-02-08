import 'package:flutter/foundation.dart';

import '../data/keller_repository.dart';
import '../models/keller_item.dart';

/// Store conectado a Supabase vía [KellerRepository].
/// [kellerItems] desde tabla keller_items; [refillNow] desde la vista refill_now.
class KellerStore extends ChangeNotifier {
  KellerStore(this._repo) {
    _load();
  }

  final KellerRepository _repo;
  final List<KellerItem> _items = [];
  final List<KellerItem> _refillNowItems = [];

  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  List<KellerItem> get kellerItems => List.unmodifiable(_items);

  /// Ítems listos para rellenar: se cargan desde la vista refill_now (no derivado).
  List<KellerItem> get refillNow => List.unmodifiable(_refillNowItems);

  int get totalItems => _items.length;
  int get refillReadyCount => _refillNowItems.length;
  int get itemsWithSales => _items.where((e) => e.soldCount > 0).length;

  Future<void> _load() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();
    try {
      final results = await Future.wait([
        _repo.fetchKellerItems(),
        _repo.fetchRefillNow(),
      ]);
      final items = results[0] as List<KellerItem>;
      final refill = results[1] as List<KellerItem>;
      _items
        ..clear()
        ..addAll(items);
      _refillNowItems
        ..clear()
        ..addAll(refill);
      _errorMessage = null;
      debugPrint('KellerStore: ${items.length} items from keller_items, ${refill.length} from refill_now');
    } catch (e, st) {
      debugPrint('KellerStore._load: $e $st');
      _errorMessage = _friendlyError(e);
    }
    _isLoading = false;
    notifyListeners();
  }

  static String _friendlyError(Object e) {
    final s = e.toString().toLowerCase();
    if (s.contains('network') || s.contains('socket')) {
      return 'Error de red. Revisá la conexión.';
    }
    if (s.contains('jwt') || s.contains('auth')) {
      return 'Error de autenticación.';
    }
    if (s.contains('row level security') || s.contains('rls')) {
      return 'Sin permiso (RLS). Revisá políticas en Supabase.';
    }
    return 'Error al cargar. Reintentá.';
  }

  /// Refresca desde Supabase.
  Future<void> refresh() async => _load();

  Future<void> addItem(KellerItem item) async {
    try {
      await _repo.upsertKellerItem(item);
      await _load();
    } catch (e, st) {
      debugPrint('KellerStore.addItem: $e $st');
      _errorMessage = _friendlyError(e);
      notifyListeners();
      rethrow;
    }
  }

  /// Elimina el ítem en Supabase (DELETE definitivo) y lo quita de la lista.
  /// Primero lo saca de la UI (optimista), luego borra en la base.
  Future<void> removeItem(String ean) async {
    _items.removeWhere((e) => e.ean == ean);
    _refillNowItems.removeWhere((e) => e.ean == ean);
    notifyListeners();
    try {
      await _repo.deleteKellerItem(ean);
    } catch (e, st) {
      debugPrint('KellerStore.removeItem: $e $st');
      await _load();
      _errorMessage = _friendlyError(e);
      notifyListeners();
      rethrow;
    }
  }

  Future<void> incrementSale(String ean) async {
    try {
      await _repo.incrementSale(ean);
      await _load();
    } catch (e, st) {
      debugPrint('KellerStore.incrementSale: $e $st');
      _errorMessage = _friendlyError(e);
      notifyListeners();
      rethrow;
    }
  }

  List<KellerItem> filteredKellerItems(String query,
      {bool onlyRefillReady = false}) {
    var list = _items;
    if (onlyRefillReady) {
      list = list.where((e) => e.isRefillReady).toList();
    }
    if (query.trim().isEmpty) return list;
    final q = query.trim().toLowerCase();
    return list
        .where((e) =>
            e.name.toLowerCase().contains(q) || e.ean.contains(q))
        .toList();
  }
}
