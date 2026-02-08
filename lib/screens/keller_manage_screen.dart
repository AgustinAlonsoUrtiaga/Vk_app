import 'package:flutter/material.dart';

import '../models/keller_item.dart';
import '../state/keller_store.dart';
import '../widgets/empty_state.dart';
import '../widgets/keller_item_card.dart';
import '../widgets/confirm_dialog.dart';

/// Pantalla "Keller (Gestionar)": agregar ítems y listar activos.
class KellerManageScreen extends StatefulWidget {
  const KellerManageScreen({super.key, required this.store});

  final KellerStore store;

  @override
  State<KellerManageScreen> createState() => _KellerManageScreenState();
}

class _KellerManageScreenState extends State<KellerManageScreen> {
  final _formKey = GlobalKey<FormState>();
  final _eanController = TextEditingController();
  final _nameController = TextEditingController();
  final _searchController = TextEditingController();
  int _qtyKeller = 1;
  bool _onlyRefillReady = false;

  @override
  void dispose() {
    _eanController.dispose();
    _nameController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  List<KellerItem> get _filteredItems => widget.store.filteredKellerItems(
        _searchController.text,
        onlyRefillReady: _onlyRefillReady,
      );

  void _submitAdd() {
    if (!_formKey.currentState!.validate()) return;
    final ean = _eanController.text.trim().replaceAll(RegExp(r'\D'), '');
    if (ean.length < 8 || ean.length > 14) return;
    final name = _nameController.text.trim();
    if (name.isEmpty) return;
    widget.store.addItem(
      KellerItem(
        ean: ean,
        name: name,
        qtyKeller: _qtyKeller,
        soldCount: 0,
        createdAt: DateTime.now(),
      ),
    );
    _eanController.clear();
    _nameController.clear();
    setState(() => _qtyKeller = 1);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Producto agregado al Keller'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _onEliminar(KellerItem item) async {
    final confirmed = await ConfirmDialog.show(
      context,
      title: 'Eliminar producto',
      message: '¿Eliminar "${item.name}" del Keller?',
      confirmLabel: 'Eliminar',
      cancelLabel: 'Cancelar',
      isDestructive: true,
    );
    if (confirmed == true) {
      widget.store.removeItem(item.ean);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Producto eliminado'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListenableBuilder(
      listenable: widget.store,
      builder: (context, _) {
        final items = _filteredItems;
        final total = widget.store.totalItems;
        final refillCount = widget.store.refillReadyCount;
        final withSales = widget.store.itemsWithSales;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Stats header
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _StatChip(
                        label: 'Total',
                        value: total.toString(),
                      ),
                      _StatChip(
                        label: 'Listos rellenar',
                        value: refillCount.toString(),
                      ),
                      _StatChip(
                        label: 'Con ventas',
                        value: withSales.toString(),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Add form
              Text(
                'Agregar al Keller',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Form(
                key: _formKey,
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextFormField(
                          controller: _eanController,
                          decoration: const InputDecoration(
                            labelText: 'EAN (8–14 dígitos)',
                            hintText: 'Ej: 4001686313521',
                          ),
                          keyboardType: TextInputType.number,
                          maxLength: 14,
                          validator: (v) {
                            final digits = v?.replaceAll(RegExp(r'\D'), '') ?? '';
                            if (digits.length < 8 || digits.length > 14) {
                              return 'EAN debe tener entre 8 y 14 dígitos';
                            }
                            return null;
                          },
                          onChanged: (_) => setState(() {}),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _nameController,
                          decoration: const InputDecoration(
                            labelText: 'Nombre',
                            hintText: 'Nombre del producto',
                          ),
                          validator: (v) {
                            if (v == null || v.trim().isEmpty) {
                              return 'Ingresá el nombre';
                            }
                            return null;
                          },
                          onChanged: (_) => setState(() {}),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Text(
                              'Cantidad en Keller:',
                              style: theme.textTheme.bodyLarge,
                            ),
                            const SizedBox(width: 12),
                            IconButton.filled(
                              onPressed: _qtyKeller > 1
                                  ? () => setState(() => _qtyKeller--)
                                  : null,
                              icon: const Icon(Icons.remove),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: Text(
                                '$_qtyKeller',
                                style: theme.textTheme.titleLarge,
                              ),
                            ),
                            IconButton.filled(
                              onPressed: () => setState(() => _qtyKeller++),
                              icon: const Icon(Icons.add),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        FilledButton.icon(
                          onPressed: _submitAdd,
                          icon: const Icon(Icons.add_circle_outline),
                          label: const Text('Agregar'),
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            minimumSize: const Size.fromHeight(52),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Search + filter
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Buscar por nombre o EAN',
                        prefixIcon: const Icon(Icons.search),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilterChip(
                    label: const Text('Solo listos'),
                    selected: _onlyRefillReady,
                    onSelected: (v) => setState(() => _onlyRefillReady = v),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                'Productos en Keller (activos)',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 280),
                child: items.isEmpty
                    ? const EmptyState(
                        key: ValueKey('empty'),
                        icon: Icons.inventory_outlined,
                        message: 'No hay productos',
                        submessage:
                            'Agregá productos con el formulario de arriba.',
                      )
                    : ListView.builder(
                        key: ValueKey('list-${items.length}'),
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final item = items[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: KellerItemCard(
                              item: item,
                              onVenta: () =>
                                  widget.store.incrementSale(item.ean),
                              onEliminar: () => _onEliminar(item),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.outline,
          ),
        ),
      ],
    );
  }
}
