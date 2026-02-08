import 'package:flutter/material.dart';

import '../models/keller_item.dart';
import '../state/keller_store.dart';
import '../widgets/empty_state.dart';
import '../widgets/refill_card.dart';
import '../widgets/confirm_dialog.dart';

/// Pantalla "Rellenar ahora": solo ítems listos (soldCount >= qtyKeller).
class RefillNowScreen extends StatefulWidget {
  const RefillNowScreen({super.key, required this.store});

  final KellerStore store;

  @override
  State<RefillNowScreen> createState() => _RefillNowScreenState();
}

class _RefillNowScreenState extends State<RefillNowScreen> {
  String? _markingEan;

  List<KellerItem> get _list => widget.store.refillNow;

  Future<void> _onRellenado(KellerItem item) async {
    final confirmed = await ConfirmDialog.show(
      context,
      title: 'Confirmar rellenado',
      message:
          '¿Marcar "${item.name}" como rellenado? Se eliminará de la lista del Keller.',
      confirmLabel: 'Sí, rellenado',
      cancelLabel: 'Cancelar',
      isDestructive: true,
    );
    if (confirmed != true) return;
    setState(() => _markingEan = item.ean);
    widget.store.removeItem(item.ean);
    setState(() => _markingEan = null);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Marcado como rellenado'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.store,
      builder: (context, _) {
        final list = _list;
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 280),
          child: list.isEmpty
              ? const EmptyState(
                  key: ValueKey('empty'),
                  icon: Icons.inventory_2_outlined,
                  message: 'No hay productos para rellenar',
                  submessage:
                      'Cuando haya ítems con vendidos ≥ Keller, aparecerán aquí.',
                )
              : CustomScrollView(
                  key: ValueKey('list-${list.length}'),
                  slivers: [
                    SliverPadding(
                      padding: const EdgeInsets.all(16),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final item = list[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: RefillCard(
                                item: item,
                                onRellenado: () => _onRellenado(item),
                                isLoading: _markingEan == item.ean,
                              ),
                            );
                          },
                          childCount: list.length,
                        ),
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }
}
