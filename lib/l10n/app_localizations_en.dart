// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Expensy';

  @override
  String get addButtonTooltip => 'Add new expense';

  @override
  String get dateLabel => 'Date';

  @override
  String get dateErrorMessage => 'Insert a valid date';

  @override
  String get amountLabel => 'Amount';

  @override
  String get currencyLabel => 'Currency';

  @override
  String get descriptionLabel => 'Description';

  @override
  String get addTagsButtonName => 'Add Tag';

  @override
  String get refund => 'Refund';

  @override
  String get addRefund => 'Add Refund';

  @override
  String get deleteRefund => 'Delete Refund';

  @override
  String get submitButtonName => 'Submit';

  @override
  String get cancelButtonName => 'Cancel';

  @override
  String get addTagLabel => 'Tag Name';

  @override
  String get editLabel => 'Edit';

  @override
  String get deleteLabel => 'Delete';

  @override
  String get deleteQuestion => 'Delete this item ?';

  @override
  String get yesLabel => 'Yes';

  @override
  String get noLabel => 'No';

  @override
  String get deletedConfirm => 'The item has been deleted';

  @override
  String get settings => 'Settings';

  @override
  String get about => 'About';

  @override
  String get backupData => 'Backup Data';

  @override
  String get restoreData => 'Restore Data';

  @override
  String get restoreDataNote => 'Restore data from file with extension .isar\nWarning! this operation overwrite existent data!';

  @override
  String get exportExcel => 'Export data in .xlsx format';

  @override
  String get invalidFile => 'Invalid File';

  @override
  String get invalidFileNote => 'Select a file with extension .isar !';

  @override
  String get fileSavedSnackBar => 'File saved';

  @override
  String get errorSnackBar => 'An error occured';

  @override
  String get close => 'close';

  @override
  String get changeTheme => 'Change Theme';

  @override
  String get deleteAllExpenses => 'Delete all expenses';

  @override
  String get deleteAllExpensesQuestion => 'Are you sure you want to eliminate all expenses ?';

  @override
  String get warning => 'Warning';

  @override
  String get newest => 'Newest';

  @override
  String get older => 'Older';

  @override
  String get highestAmount => 'Highest amount';

  @override
  String get lowestAmount => 'Lowest amount';

  @override
  String get selectPaymentAccount => 'Select payment account';

  @override
  String get paymentAccounts => 'Payment accounts';

  @override
  String get addPaymentAccountLabel => 'Account Name';

  @override
  String get defaultCurrencyLabel => 'Default currency';

  @override
  String get searchSomething => 'Type something';

  @override
  String get noData => 'No Data';

  @override
  String get genericError => 'An error occured';

  @override
  String get total => 'Total';

  @override
  String get initialExpense => 'Initial Expense';

  @override
  String get expensesIn => 'Expenses in ';

  @override
  String get graphicView => 'View By';

  @override
  String get year => 'Year';

  @override
  String get month => 'Month';

  @override
  String get allYears => 'All years';

  @override
  String get chart => 'Chart';

  @override
  String get importFromExcel => 'Import data from an excel file';

  @override
  String get importFromExcelNote => 'Refer to the documentation to learn how to correctly set the data in the excel file';

  @override
  String get excelImportSuccess => 'Excel imported correctly, lines skipped ';

  @override
  String get fileNotFound => 'File not found';

  @override
  String get noSheetFound => 'No sheet named \'Expenses\' found';

  @override
  String get excelParseError => 'Error, check the data entered in the excel file';

  @override
  String get aboutAppDescription => 'This app makes it easy for you to track your daily expenses.\nYou can add, edit and delete expenses, view their progress in the graph, add payment accounts and tags to categorize your expenses.';

  @override
  String get developedBy => 'Developed by:';

  @override
  String get privacyPolicy => 'Last updated: 2024\n\n1. Introduction\nYour privacy is important to us. This Privacy Policy explains how we collect, use, and protect your personal data when you use our mobile application (\"App\"). Our App operates entirely offline and does not transmit personal data over the internet. All data is stored locally on your device.\n\n2. Data Collection\nPersonal Data\nWe do not collect, store, or process any personally identifiable information. The App operates entirely offline, and all data created or managed in the App remains on your device.\n\nNon-Personal Data\nWe do not collect any non-personal data for analytics or marketing purposes. All data managed by the App stays exclusively on your device and is not accessible to us or third parties.\n\n3. Use of Data\nSince our App does not collect personal data or connect to external services, your data will not be shared with third parties or used for any purpose other than using the App itself.\n\n4. Data Security\nAll data you enter in the App is saved locally on your device. It is your responsibility to protect the device with security measures such as passwords, fingerprints, or other protection methods.\n\n5. User Rights\nSince we do not collect or store your personal data, there is no need to exercise rights such as access, rectification, deletion, or data portability under the GDPR. All data is under your control and resides solely on your device.\n\n6. Changes to the Privacy Policy\nWe reserve the right to update this Privacy Policy at any time. We encourage you to periodically review this page for any changes.';

  @override
  String get appVersion => 'App Version: ';
}
