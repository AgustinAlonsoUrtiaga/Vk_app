// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Keller Refill';

  @override
  String get appSubtitle => 'Internal operation';

  @override
  String get refillNow => 'Refill now';

  @override
  String get kellerManage => 'Keller (Manage)';

  @override
  String get refresh => 'Refresh';

  @override
  String get refreshTooltip => 'Refresh data';

  @override
  String get languageEs => 'ES';

  @override
  String get languageDe => 'DE';

  @override
  String get languageEn => 'EN';

  @override
  String get confirmRefillTitle => 'Confirm refill';

  @override
  String confirmRefillMessage(String name) {
    return 'Mark \"$name\" as refilled? It will be removed from the Keller list.';
  }

  @override
  String get yesRefill => 'Yes, refilled';

  @override
  String get cancel => 'Cancel';

  @override
  String get markedAsRefilled => 'Marked as refilled';

  @override
  String get noProductsToRefill => 'No products to refill';

  @override
  String get noProductsToRefillSub =>
      'When items with sales ≥ Keller exist, they will appear here.';

  @override
  String get readyToRefill => 'READY TO REFILL';

  @override
  String get buttonRefilled => '✅ Refilled';

  @override
  String vendidosKeller(int sold, int qty) {
    return 'Sold $sold / Keller $qty';
  }

  @override
  String get statTotal => 'Total';

  @override
  String get statRefillReady => 'Refill ready';

  @override
  String get statWithSales => 'With sales';

  @override
  String get addToKeller => 'Add to Keller';

  @override
  String get eanLabel => 'EAN (8–14 digits)';

  @override
  String get eanHint => 'e.g. 4001686313521';

  @override
  String get scanEanTitle => 'Scan EAN';

  @override
  String get scanEanHint => 'Hold barcode within frame';

  @override
  String get scanEanTooltip => 'Scan with camera';

  @override
  String get eanError => 'EAN must have 8 to 14 digits';

  @override
  String get nameLabel => 'Name';

  @override
  String get nameHint => 'Product name';

  @override
  String get nameError => 'Enter name';

  @override
  String get qtyKellerLabel => 'Quantity in Keller:';

  @override
  String get addButton => 'Add';

  @override
  String get searchHint => 'Search by name or EAN';

  @override
  String get filterOnlyReady => 'Only ready';

  @override
  String get productsInKeller => 'Products in Keller (active)';

  @override
  String get noProducts => 'No products';

  @override
  String get noProductsSub => 'Add products with the form above.';

  @override
  String get deleteProduct => 'Delete product';

  @override
  String deleteProductMessage(String name) {
    return 'Remove \"$name\" from Keller?';
  }

  @override
  String get delete => 'Delete';

  @override
  String get productAdded => 'Product added to Keller';

  @override
  String get productDeleted => 'Product deleted';

  @override
  String get kellerLabel => 'Keller:';

  @override
  String get vendidosLabel => 'Sold:';

  @override
  String get addSale => '+ Sale';

  @override
  String get deleteButton => 'Delete';

  @override
  String get readyBadge => 'Ready';

  @override
  String get dataRefreshed => 'Data updated';

  @override
  String get errorLoading => 'Error loading';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';
}
