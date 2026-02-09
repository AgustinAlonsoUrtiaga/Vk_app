import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/keller_item.dart';
import '../state/keller_store.dart';
import '../widgets/empty_state.dart';
import '../widgets/keller_item_card.dart';
import '../widgets/confirm_dialog.dart';
import '../widgets/premium_card.dart';
import '../widgets/stat_header.dart';
import 'ean_scanner_screen.dart';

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
  String? _markingEan;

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

  Future<void> _openEanScanner() async {
    if (!kIsWeb) return;
    final result = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => const EanScannerScreen()),
    );
    if (result != null && mounted) {
      _eanController.text = result;
      setState(() {});
    }
  }

  Future<void> _submitAdd() async {
    final l10n = AppLocalizations.of(context)!;
    if (!_formKey.currentState!.validate()) return;
    final ean = _eanController.text.trim().replaceAll(RegExp(r'\D'), '');
    if (ean.length < 8 || ean.length > 14) return;
    final name = _nameController.text.trim();
    if (name.isEmpty) return;
    try {
      await widget.store.addItem(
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
        SnackBar(
          content: Text(l10n.productAdded),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (_) {
      if (!mounted) return;
      final theme = Theme.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.errorGeneric,
            style: TextStyle(color: theme.colorScheme.onError, fontSize: 14),
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor: theme.colorScheme.error,
        ),
      );
    }
  }

  Future<void> _onEliminar(KellerItem item) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await ConfirmDialog.show(
      context,
      title: l10n.deleteProduct,
      message: l10n.deleteProductMessage(item.name),
      confirmLabel: l10n.delete,
      cancelLabel: l10n.cancel,
      isDestructive: true,
    );
    if (confirmed != true) return;
    try {
      await widget.store.removeItem(item.ean);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.productDeleted),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (_) {
      if (!mounted) return;
      final theme = Theme.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.errorGeneric,
            style: TextStyle(color: theme.colorScheme.onError, fontSize: 14),
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor: theme.colorScheme.error,
        ),
      );
    }
  }

  Future<void> _onRellenado(KellerItem item) async {
    final l10n = AppLocalizations.of(context)!;
    final confirmed = await ConfirmDialog.show(
      context,
      title: l10n.confirmRefillTitle,
      message: l10n.confirmRefillMessage(item.name),
      confirmLabel: l10n.yesRefill,
      cancelLabel: l10n.cancel,
      isDestructive: true,
    );
    if (confirmed != true) return;
    setState(() => _markingEan = item.ean);
    try {
      await widget.store.removeItem(item.ean);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.markedAsRefilled),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (_) {
      if (!mounted) return;
      final theme = Theme.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.errorGeneric,
            style: TextStyle(color: theme.colorScheme.onError, fontSize: 14),
          ),
          behavior: SnackBarBehavior.floating,
          backgroundColor: theme.colorScheme.error,
        ),
      );
    }
    setState(() => _markingEan = null);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    return ListenableBuilder(
      listenable: widget.store,
      builder: (context, _) {
        if (widget.store.isLoading && widget.store.kellerItems.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }
        if (widget.store.errorMessage != null &&
            widget.store.kellerItems.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    l10n.errorLoading,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.store.errorMessage!,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.outline,
                    ),
                  ),
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: () => widget.store.refresh(),
                    icon: const Icon(Icons.refresh_rounded, size: 20),
                    label: Text(l10n.refresh),
                  ),
                ],
              ),
            ),
          );
        }
        final rawItems = _filteredItems;
        final items = List<KellerItem>.from(rawItems)
          ..sort((a, b) {
            if (a.isRefillReady && !b.isRefillReady) return -1;
            if (!a.isRefillReady && b.isRefillReady) return 1;
            return a.name.compareTo(b.name);
          });
        final total = widget.store.totalItems;
        final refillCount = widget.store.refillReadyCount;
        final withSales = widget.store.itemsWithSales;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              PremiumCard(
                padding: EdgeInsets.zero,
                child: StatHeader(
                  stats: [
                    StatHeaderItem(label: l10n.statTotal, value: total.toString()),
                    StatHeaderItem(label: l10n.statRefillReady, value: refillCount.toString()),
                    StatHeaderItem(label: l10n.statWithSales, value: withSales.toString()),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              Text(
                l10n.addToKeller,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 14),
              Form(
                key: _formKey,
                child: PremiumCard(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TextFormField(
                        controller: _eanController,
                        decoration: InputDecoration(
                          labelText: l10n.eanLabel,
                          hintText: l10n.eanHint,
                          helperText: ' ',
                          suffixIcon: kIsWeb
                              ? IconButton(
                                  onPressed: _openEanScanner,
                                  icon: const Icon(Icons.qr_code_scanner_rounded),
                                  tooltip: l10n.scanEanTooltip,
                                )
                              : null,
                        ),
                        keyboardType: TextInputType.number,
                        maxLength: 14,
                        validator: (v) {
                          final digits = v?.replaceAll(RegExp(r'\D'), '') ?? '';
                          if (digits.length < 8 || digits.length > 14) {
                            return l10n.eanError;
                          }
                          return null;
                        },
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _nameController,
                        decoration: InputDecoration(
                          labelText: l10n.nameLabel,
                          hintText: l10n.nameHint,
                          helperText: ' ',
                        ),
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return l10n.nameError;
                          }
                          return null;
                        },
                        onChanged: (_) => setState(() {}),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Text(
                            l10n.qtyKellerLabel,
                            style: theme.textTheme.bodyLarge,
                          ),
                          const SizedBox(width: 16),
                          IconButton.filled(
                            onPressed: _qtyKeller > 1
                                ? () => setState(() => _qtyKeller--)
                                : null,
                            icon: const Icon(Icons.remove_rounded),
                            style: IconButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              '$_qtyKeller',
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          IconButton.filled(
                            onPressed: () => setState(() => _qtyKeller++),
                            icon: const Icon(Icons.add_rounded),
                            style: IconButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      FilledButton.icon(
                        onPressed: widget.store.isLoading ? null : _submitAdd,
                        icon: const Icon(Icons.add_rounded, size: 20),
                        label: Text(l10n.addButton),
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          minimumSize: const Size.fromHeight(52),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),
              TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: l10n.searchHint,
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    size: 22,
                    color: theme.colorScheme.outline,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
                onChanged: (_) => setState(() {}),
              ),
              const SizedBox(height: 12),
              FilterChip(
                label: Text(l10n.filterOnlyReady),
                selected: _onlyRefillReady,
                onSelected: (v) => setState(() => _onlyRefillReady = v),
              ),
              const SizedBox(height: 18),
              Text(
                l10n.productsInKeller,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 12),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 280),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                child: items.isEmpty
                    ? Column(
                        key: const ValueKey('empty'),
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          EmptyState(
                            icon: Icons.inventory_outlined,
                            message: l10n.noProducts,
                            submessage: l10n.noProductsSub,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              'Si en Supabase hay filas en keller_items y no ves nada, revisá las políticas RLS (rol anon) en el SQL Editor.',
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.outline,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ),
                        ],
                      )
                    : ListView.builder(
                        key: ValueKey('list-${items.length}'),
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final item = items[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 14),
                            child: KellerItemCard(
                              item: item,
                              onVenta: () async {
                                try {
                                  await widget.store.incrementSale(item.ean);
                                } catch (_) {
                                  if (!mounted) return;
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        l10n.errorGeneric,
                                        style: TextStyle(color: theme.colorScheme.onError, fontSize: 14),
                                      ),
                                      behavior: SnackBarBehavior.floating,
                                      backgroundColor: theme.colorScheme.error,
                                    ),
                                  );
                                }
                              },
                              onEliminar: () => _onEliminar(item),
                              onRellenado: item.isRefillReady
                                  ? () => _onRellenado(item)
                                  : null,
                              isMarkingRellenado: _markingEan == item.ean,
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
