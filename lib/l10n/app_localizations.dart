import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_it.dart';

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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('it')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Expensy'**
  String get appTitle;

  /// No description provided for @addButtonTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add new expense'**
  String get addButtonTooltip;

  /// No description provided for @dateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateLabel;

  /// No description provided for @dateErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Insert a valid date'**
  String get dateErrorMessage;

  /// No description provided for @amountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amountLabel;

  /// No description provided for @currencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currencyLabel;

  /// No description provided for @descriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get descriptionLabel;

  /// No description provided for @addTagsButtonName.
  ///
  /// In en, this message translates to:
  /// **'Add Tag'**
  String get addTagsButtonName;

  /// No description provided for @refund.
  ///
  /// In en, this message translates to:
  /// **'Refund'**
  String get refund;

  /// No description provided for @addRefund.
  ///
  /// In en, this message translates to:
  /// **'Add Refund'**
  String get addRefund;

  /// No description provided for @deleteRefund.
  ///
  /// In en, this message translates to:
  /// **'Delete Refund'**
  String get deleteRefund;

  /// No description provided for @submitButtonName.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submitButtonName;

  /// No description provided for @cancelButtonName.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelButtonName;

  /// No description provided for @addTagLabel.
  ///
  /// In en, this message translates to:
  /// **'Tag Name'**
  String get addTagLabel;

  /// No description provided for @editLabel.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editLabel;

  /// No description provided for @deleteLabel.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteLabel;

  /// No description provided for @deleteQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete this item ?'**
  String get deleteQuestion;

  /// No description provided for @yesLabel.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yesLabel;

  /// No description provided for @noLabel.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get noLabel;

  /// No description provided for @deletedConfirm.
  ///
  /// In en, this message translates to:
  /// **'The item has been deleted'**
  String get deletedConfirm;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @backupData.
  ///
  /// In en, this message translates to:
  /// **'Backup Data'**
  String get backupData;

  /// No description provided for @restoreData.
  ///
  /// In en, this message translates to:
  /// **'Restore Data'**
  String get restoreData;

  /// No description provided for @restoreDataNote.
  ///
  /// In en, this message translates to:
  /// **'Restore data from file with extension .isar\nWarning! this operation overwrite existent data!'**
  String get restoreDataNote;

  /// No description provided for @exportExcel.
  ///
  /// In en, this message translates to:
  /// **'Export data in .xlsx format'**
  String get exportExcel;

  /// No description provided for @invalidFile.
  ///
  /// In en, this message translates to:
  /// **'Invalid File'**
  String get invalidFile;

  /// No description provided for @invalidFileNote.
  ///
  /// In en, this message translates to:
  /// **'Select a file with extension .isar !'**
  String get invalidFileNote;

  /// No description provided for @fileSavedSnackBar.
  ///
  /// In en, this message translates to:
  /// **'File saved'**
  String get fileSavedSnackBar;

  /// No description provided for @errorSnackBar.
  ///
  /// In en, this message translates to:
  /// **'An error occured'**
  String get errorSnackBar;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'close'**
  String get close;

  /// No description provided for @changeTheme.
  ///
  /// In en, this message translates to:
  /// **'Change Theme'**
  String get changeTheme;

  /// No description provided for @deleteAllExpenses.
  ///
  /// In en, this message translates to:
  /// **'Delete all expenses'**
  String get deleteAllExpenses;

  /// No description provided for @deleteAllExpensesQuestion.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to eliminate all expenses ?'**
  String get deleteAllExpensesQuestion;

  /// No description provided for @warning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get warning;

  /// No description provided for @newest.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get newest;

  /// No description provided for @older.
  ///
  /// In en, this message translates to:
  /// **'Older'**
  String get older;

  /// No description provided for @highestAmount.
  ///
  /// In en, this message translates to:
  /// **'Highest amount'**
  String get highestAmount;

  /// No description provided for @lowestAmount.
  ///
  /// In en, this message translates to:
  /// **'Lowest amount'**
  String get lowestAmount;

  /// No description provided for @selectPaymentAccount.
  ///
  /// In en, this message translates to:
  /// **'Select payment account'**
  String get selectPaymentAccount;

  /// No description provided for @paymentAccounts.
  ///
  /// In en, this message translates to:
  /// **'Payment accounts'**
  String get paymentAccounts;

  /// No description provided for @addPaymentAccountLabel.
  ///
  /// In en, this message translates to:
  /// **'Account Name'**
  String get addPaymentAccountLabel;

  /// No description provided for @defaultCurrencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Default currency'**
  String get defaultCurrencyLabel;

  /// No description provided for @searchSomething.
  ///
  /// In en, this message translates to:
  /// **'Type something'**
  String get searchSomething;

  /// No description provided for @noData.
  ///
  /// In en, this message translates to:
  /// **'No Data'**
  String get noData;

  /// No description provided for @genericError.
  ///
  /// In en, this message translates to:
  /// **'An error occured'**
  String get genericError;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @initialExpense.
  ///
  /// In en, this message translates to:
  /// **'Initial Expense'**
  String get initialExpense;

  /// No description provided for @expensesIn.
  ///
  /// In en, this message translates to:
  /// **'Expenses in '**
  String get expensesIn;

  /// No description provided for @graphicView.
  ///
  /// In en, this message translates to:
  /// **'View By'**
  String get graphicView;

  /// No description provided for @year.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get year;

  /// No description provided for @month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// No description provided for @allYears.
  ///
  /// In en, this message translates to:
  /// **'All years'**
  String get allYears;

  /// No description provided for @chart.
  ///
  /// In en, this message translates to:
  /// **'Chart'**
  String get chart;

  /// No description provided for @importFromExcel.
  ///
  /// In en, this message translates to:
  /// **'Import data from an excel file'**
  String get importFromExcel;

  /// No description provided for @importFromExcelNote.
  ///
  /// In en, this message translates to:
  /// **'Refer to the documentation to learn how to correctly set the data in the excel file'**
  String get importFromExcelNote;

  /// No description provided for @excelImportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Excel imported correctly, lines skipped '**
  String get excelImportSuccess;

  /// No description provided for @fileNotFound.
  ///
  /// In en, this message translates to:
  /// **'File not found'**
  String get fileNotFound;

  /// No description provided for @noSheetFound.
  ///
  /// In en, this message translates to:
  /// **'No sheet named \'Expenses\' found'**
  String get noSheetFound;

  /// No description provided for @excelParseError.
  ///
  /// In en, this message translates to:
  /// **'Error, check the data entered in the excel file'**
  String get excelParseError;

  /// No description provided for @aboutAppDescription.
  ///
  /// In en, this message translates to:
  /// **'This app makes it easy for you to track your daily expenses.\nYou can add, edit and delete expenses, view their progress in the graph, add payment accounts and tags to categorize your expenses.'**
  String get aboutAppDescription;

  /// No description provided for @developedBy.
  ///
  /// In en, this message translates to:
  /// **'Developed by:'**
  String get developedBy;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Last updated: 2024\n\n1. Introduction\nYour privacy is important to us. This Privacy Policy explains how we collect, use, and protect your personal data when you use our mobile application (\"App\"). Our App operates entirely offline and does not transmit personal data over the internet. All data is stored locally on your device.\n\n2. Data Collection\nPersonal Data\nWe do not collect, store, or process any personally identifiable information. The App operates entirely offline, and all data created or managed in the App remains on your device.\n\nNon-Personal Data\nWe do not collect any non-personal data for analytics or marketing purposes. All data managed by the App stays exclusively on your device and is not accessible to us or third parties.\n\n3. Use of Data\nSince our App does not collect personal data or connect to external services, your data will not be shared with third parties or used for any purpose other than using the App itself.\n\n4. Data Security\nAll data you enter in the App is saved locally on your device. It is your responsibility to protect the device with security measures such as passwords, fingerprints, or other protection methods.\n\n5. User Rights\nSince we do not collect or store your personal data, there is no need to exercise rights such as access, rectification, deletion, or data portability under the GDPR. All data is under your control and resides solely on your device.\n\n6. Changes to the Privacy Policy\nWe reserve the right to update this Privacy Policy at any time. We encourage you to periodically review this page for any changes.'**
  String get privacyPolicy;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'App Version: '**
  String get appVersion;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'it'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'it': return AppLocalizationsIt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
