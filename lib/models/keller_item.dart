/// Modelo de un ítem en el Keller (mock / futuro Supabase).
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
