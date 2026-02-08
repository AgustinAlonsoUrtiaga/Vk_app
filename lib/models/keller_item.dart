/// Nivel de urgencia para rellenar (según ratio vendidos/keller).
enum UrgencyLevel { ok, soon, urgent }

/// Modelo de un ítem en el Keller (tabla keller_items / view refill_now).
class KellerItem {
  const KellerItem({
    required this.ean,
    required this.name,
    required this.qtyKeller,
    required this.soldCount,
    required this.createdAt,
  });

  final String ean;
  final String name;
  final int qtyKeller;
  final int soldCount;
  final DateTime createdAt;

  bool get isRefillReady => soldCount >= qtyKeller;

  /// ok = tranquilo, soon = cerca de llenar, urgent = listo para rellenar.
  UrgencyLevel get urgencyLevel {
    if (qtyKeller <= 0) return UrgencyLevel.ok;
    final ratio = soldCount / qtyKeller;
    if (ratio >= 1) return UrgencyLevel.urgent;
    if (ratio >= 0.7) return UrgencyLevel.soon;
    return UrgencyLevel.ok;
  }

  /// Desde fila Supabase (snake_case).
  factory KellerItem.fromJson(Map<String, dynamic> json) {
    final createdAt = json['created_at'];
    return KellerItem(
      ean: json['ean'] as String,
      name: (json['name'] as String?) ?? '',
      qtyKeller: (json['qty_keller'] as num?)?.toInt() ?? 0,
      soldCount: (json['sold_count'] as num?)?.toInt() ?? 0,
      createdAt: createdAt is String
          ? DateTime.tryParse(createdAt) ?? DateTime.now()
          : DateTime.now(),
    );
  }

  KellerItem copyWith({
    String? ean,
    String? name,
    int? qtyKeller,
    int? soldCount,
    DateTime? createdAt,
  }) {
    return KellerItem(
      ean: ean ?? this.ean,
      name: name ?? this.name,
      qtyKeller: qtyKeller ?? this.qtyKeller,
      soldCount: soldCount ?? this.soldCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
