// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Keller Refill';

  @override
  String get appSubtitle => 'Interner Betrieb';

  @override
  String get refillNow => 'Jetzt auffüllen';

  @override
  String get kellerManage => 'Keller (Verwalten)';

  @override
  String get refresh => 'Aktualisieren';

  @override
  String get refreshTooltip => 'Daten aktualisieren';

  @override
  String get languageEs => 'ES';

  @override
  String get languageDe => 'DE';

  @override
  String get languageEn => 'EN';

  @override
  String get confirmRefillTitle => 'Auffüllen bestätigen';

  @override
  String confirmRefillMessage(String name) {
    return '\"$name\" als aufgefüllt markieren? Es wird aus der Keller-Liste entfernt.';
  }

  @override
  String get yesRefill => 'Ja, aufgefüllt';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get markedAsRefilled => 'Als aufgefüllt markiert';

  @override
  String get noProductsToRefill => 'Keine Produkte zum Auffüllen';

  @override
  String get noProductsToRefillSub =>
      'Wenn Artikel mit Verkäufen ≥ Keller vorhanden sind, erscheinen sie hier.';

  @override
  String get readyToRefill => 'BEREIT ZUM AUFFÜLLEN';

  @override
  String get buttonRefilled => '✅ Aufgefüllt';

  @override
  String vendidosKeller(int sold, int qty) {
    return 'Verkauft $sold / Keller $qty';
  }

  @override
  String get statTotal => 'Gesamt';

  @override
  String get statRefillReady => 'Auffüllbereit';

  @override
  String get statWithSales => 'Mit Verkäufen';

  @override
  String get addToKeller => 'Zum Keller hinzufügen';

  @override
  String get eanLabel => 'EAN (8–14 Ziffern)';

  @override
  String get eanHint => 'z. B.: 4001686313521';

  @override
  String get scanEanTitle => 'EAN scannen';

  @override
  String get scanEanHint => 'Barcode in den Rahmen halten';

  @override
  String get scanEanTooltip => 'Mit Kamera scannen';

  @override
  String get eanError => 'EAN muss 8 bis 14 Ziffern haben';

  @override
  String get nameLabel => 'Name';

  @override
  String get nameHint => 'Produktname';

  @override
  String get nameError => 'Name eingeben';

  @override
  String get qtyKellerLabel => 'Menge im Keller:';

  @override
  String get addButton => 'Hinzufügen';

  @override
  String get searchHint => 'Nach Name oder EAN suchen';

  @override
  String get filterOnlyReady => 'Nur bereite';

  @override
  String get productsInKeller => 'Produkte im Keller (aktiv)';

  @override
  String get noProducts => 'Keine Produkte';

  @override
  String get noProductsSub => 'Produkte mit dem Formular oben hinzufügen.';

  @override
  String get deleteProduct => 'Produkt löschen';

  @override
  String deleteProductMessage(String name) {
    return '\"$name\" aus dem Keller entfernen?';
  }

  @override
  String get delete => 'Löschen';

  @override
  String get productAdded => 'Produkt zum Keller hinzugefügt';

  @override
  String get productDeleted => 'Produkt gelöscht';

  @override
  String get kellerLabel => 'Keller:';

  @override
  String get vendidosLabel => 'Verkauft:';

  @override
  String get addSale => '+ Verkauf';

  @override
  String get deleteButton => 'Löschen';

  @override
  String get readyBadge => 'Bereit';

  @override
  String get dataRefreshed => 'Daten aktualisiert';

  @override
  String get errorLoading => 'Ladefehler';

  @override
  String get errorGeneric =>
      'Etwas ist schiefgelaufen. Bitte erneut versuchen.';
}
