import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In de, this message translates to:
  /// **'Keller Refill'**
  String get appTitle;

  /// No description provided for @appSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Interner Betrieb'**
  String get appSubtitle;

  /// No description provided for @refillNow.
  ///
  /// In de, this message translates to:
  /// **'Jetzt auffüllen'**
  String get refillNow;

  /// No description provided for @kellerManage.
  ///
  /// In de, this message translates to:
  /// **'Keller (Verwalten)'**
  String get kellerManage;

  /// No description provided for @refresh.
  ///
  /// In de, this message translates to:
  /// **'Aktualisieren'**
  String get refresh;

  /// No description provided for @refreshTooltip.
  ///
  /// In de, this message translates to:
  /// **'Daten aktualisieren'**
  String get refreshTooltip;

  /// No description provided for @languageEs.
  ///
  /// In de, this message translates to:
  /// **'ES'**
  String get languageEs;

  /// No description provided for @languageDe.
  ///
  /// In de, this message translates to:
  /// **'DE'**
  String get languageDe;

  /// No description provided for @languageEn.
  ///
  /// In de, this message translates to:
  /// **'EN'**
  String get languageEn;

  /// No description provided for @confirmRefillTitle.
  ///
  /// In de, this message translates to:
  /// **'Auffüllen bestätigen'**
  String get confirmRefillTitle;

  /// No description provided for @confirmRefillMessage.
  ///
  /// In de, this message translates to:
  /// **'\"{name}\" als aufgefüllt markieren? Es wird aus der Keller-Liste entfernt.'**
  String confirmRefillMessage(String name);

  /// No description provided for @yesRefill.
  ///
  /// In de, this message translates to:
  /// **'Ja, aufgefüllt'**
  String get yesRefill;

  /// No description provided for @cancel.
  ///
  /// In de, this message translates to:
  /// **'Abbrechen'**
  String get cancel;

  /// No description provided for @markedAsRefilled.
  ///
  /// In de, this message translates to:
  /// **'Als aufgefüllt markiert'**
  String get markedAsRefilled;

  /// No description provided for @noProductsToRefill.
  ///
  /// In de, this message translates to:
  /// **'Keine Produkte zum Auffüllen'**
  String get noProductsToRefill;

  /// No description provided for @noProductsToRefillSub.
  ///
  /// In de, this message translates to:
  /// **'Wenn Artikel mit Verkäufen ≥ Keller vorhanden sind, erscheinen sie hier.'**
  String get noProductsToRefillSub;

  /// No description provided for @readyToRefill.
  ///
  /// In de, this message translates to:
  /// **'BEREIT ZUM AUFFÜLLEN'**
  String get readyToRefill;

  /// No description provided for @buttonRefilled.
  ///
  /// In de, this message translates to:
  /// **'✅ Aufgefüllt'**
  String get buttonRefilled;

  /// No description provided for @vendidosKeller.
  ///
  /// In de, this message translates to:
  /// **'Verkauft {sold} / Keller {qty}'**
  String vendidosKeller(int sold, int qty);

  /// No description provided for @statTotal.
  ///
  /// In de, this message translates to:
  /// **'Gesamt'**
  String get statTotal;

  /// No description provided for @statRefillReady.
  ///
  /// In de, this message translates to:
  /// **'Auffüllbereit'**
  String get statRefillReady;

  /// No description provided for @statWithSales.
  ///
  /// In de, this message translates to:
  /// **'Mit Verkäufen'**
  String get statWithSales;

  /// No description provided for @addToKeller.
  ///
  /// In de, this message translates to:
  /// **'Zum Keller hinzufügen'**
  String get addToKeller;

  /// No description provided for @eanLabel.
  ///
  /// In de, this message translates to:
  /// **'EAN (8–14 Ziffern)'**
  String get eanLabel;

  /// No description provided for @eanHint.
  ///
  /// In de, this message translates to:
  /// **'z. B.: 4001686313521'**
  String get eanHint;

  /// No description provided for @scanEanTitle.
  ///
  /// In de, this message translates to:
  /// **'EAN scannen'**
  String get scanEanTitle;

  /// No description provided for @scanEanHint.
  ///
  /// In de, this message translates to:
  /// **'Barcode in den Rahmen halten'**
  String get scanEanHint;

  /// No description provided for @scanEanTooltip.
  ///
  /// In de, this message translates to:
  /// **'Mit Kamera scannen'**
  String get scanEanTooltip;

  /// No description provided for @eanError.
  ///
  /// In de, this message translates to:
  /// **'EAN muss 8 bis 14 Ziffern haben'**
  String get eanError;

  /// No description provided for @nameLabel.
  ///
  /// In de, this message translates to:
  /// **'Name'**
  String get nameLabel;

  /// No description provided for @nameHint.
  ///
  /// In de, this message translates to:
  /// **'Produktname'**
  String get nameHint;

  /// No description provided for @nameError.
  ///
  /// In de, this message translates to:
  /// **'Name eingeben'**
  String get nameError;

  /// No description provided for @qtyKellerLabel.
  ///
  /// In de, this message translates to:
  /// **'Menge im Keller:'**
  String get qtyKellerLabel;

  /// No description provided for @addButton.
  ///
  /// In de, this message translates to:
  /// **'Hinzufügen'**
  String get addButton;

  /// No description provided for @searchHint.
  ///
  /// In de, this message translates to:
  /// **'Nach Name oder EAN suchen'**
  String get searchHint;

  /// No description provided for @filterOnlyReady.
  ///
  /// In de, this message translates to:
  /// **'Nur bereite'**
  String get filterOnlyReady;

  /// No description provided for @productsInKeller.
  ///
  /// In de, this message translates to:
  /// **'Produkte im Keller (aktiv)'**
  String get productsInKeller;

  /// No description provided for @noProducts.
  ///
  /// In de, this message translates to:
  /// **'Keine Produkte'**
  String get noProducts;

  /// No description provided for @noProductsSub.
  ///
  /// In de, this message translates to:
  /// **'Produkte mit dem Formular oben hinzufügen.'**
  String get noProductsSub;

  /// No description provided for @deleteProduct.
  ///
  /// In de, this message translates to:
  /// **'Produkt löschen'**
  String get deleteProduct;

  /// No description provided for @deleteProductMessage.
  ///
  /// In de, this message translates to:
  /// **'\"{name}\" aus dem Keller entfernen?'**
  String deleteProductMessage(String name);

  /// No description provided for @delete.
  ///
  /// In de, this message translates to:
  /// **'Löschen'**
  String get delete;

  /// No description provided for @productAdded.
  ///
  /// In de, this message translates to:
  /// **'Produkt zum Keller hinzugefügt'**
  String get productAdded;

  /// No description provided for @productDeleted.
  ///
  /// In de, this message translates to:
  /// **'Produkt gelöscht'**
  String get productDeleted;

  /// No description provided for @kellerLabel.
  ///
  /// In de, this message translates to:
  /// **'Keller:'**
  String get kellerLabel;

  /// No description provided for @vendidosLabel.
  ///
  /// In de, this message translates to:
  /// **'Verkauft:'**
  String get vendidosLabel;

  /// No description provided for @addSale.
  ///
  /// In de, this message translates to:
  /// **'+ Verkauf'**
  String get addSale;

  /// No description provided for @deleteButton.
  ///
  /// In de, this message translates to:
  /// **'Löschen'**
  String get deleteButton;

  /// No description provided for @readyBadge.
  ///
  /// In de, this message translates to:
  /// **'Bereit'**
  String get readyBadge;

  /// No description provided for @dataRefreshed.
  ///
  /// In de, this message translates to:
  /// **'Daten aktualisiert'**
  String get dataRefreshed;

  /// No description provided for @errorLoading.
  ///
  /// In de, this message translates to:
  /// **'Ladefehler'**
  String get errorLoading;

  /// No description provided for @errorGeneric.
  ///
  /// In de, this message translates to:
  /// **'Etwas ist schiefgelaufen. Bitte erneut versuchen.'**
  String get errorGeneric;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
