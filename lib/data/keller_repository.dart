import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/keller_item.dart';

/// Capa de datos: operaciones contra Supabase (keller_items, refill_now).
class KellerRepository {
  KellerRepository(this._client);

  final SupabaseClient _client;

  /// Lista todos los ítems de keller_items.
  /// Columnas: ean, name, qty_keller, sold_count, created_at (id/updated_at no usados).
  Future<List<KellerItem>> fetchKellerItems() async {
    final res = await _client
        .from('keller_items')
        .select('ean, name, qty_keller, sold_count, created_at');
    final list = res as List<dynamic>;
    return list
        .map((e) => KellerItem.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  /// Lista ítems listos para rellenar (view refill_now).
  Future<List<KellerItem>> fetchRefillNow() async {
    final res = await _client.from('refill_now').select();
    final list = res as List<dynamic>;
    return list
        .map((e) => KellerItem.fromJson(Map<String, dynamic>.from(e as Map)))
        .toList();
  }

  /// Inserta un ítem. Si ya existe el EAN, actualiza name y qty_keller y resetea sold_count.
  Future<void> upsertKellerItem(KellerItem item) async {
    final payload = {
      'ean': item.ean,
      'name': item.name,
      'qty_keller': item.qtyKeller,
      'sold_count': 0,
      'created_at': item.createdAt.toUtc().toIso8601String(),
    };
    try {
      await _client.from('keller_items').insert(payload);
    } catch (e) {
      final msg = e.toString();
      if (msg.contains('23505') || msg.contains('duplicate') || msg.contains('unique')) {
        await _client.from('keller_items').update({
          'name': item.name,
          'qty_keller': item.qtyKeller,
          'sold_count': 0,
        }).eq('ean', item.ean);
      } else {
        rethrow;
      }
    }
  }

  /// Elimina el ítem de la base de datos por completo (DELETE FROM keller_items WHERE ean = ?).
  /// Después de esto el producto ya no existe en la tabla.
  Future<void> deleteKellerItem(String ean) async {
    await _client.from('keller_items').delete().eq('ean', ean);
  }

  /// Incrementa sold_count en 1 para el ean dado.
  Future<void> incrementSale(String ean) async {
    final res = await _client
        .from('keller_items')
        .select('sold_count')
        .eq('ean', ean)
        .maybeSingle();
    if (res == null) return;
    final current = (res['sold_count'] as num?)?.toInt() ?? 0;
    await _client
        .from('keller_items')
        .update({'sold_count': current + 1}).eq('ean', ean);
  }
}
