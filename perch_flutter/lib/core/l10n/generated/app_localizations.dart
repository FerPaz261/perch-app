import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('en'),
    Locale('es'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Perch'**
  String get appName;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get navActivity;

  /// No description provided for @navBudgets.
  ///
  /// In en, this message translates to:
  /// **'Budgets'**
  String get navBudgets;

  /// No description provided for @navPlans.
  ///
  /// In en, this message translates to:
  /// **'Plans'**
  String get navPlans;

  /// No description provided for @navStats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get navStats;

  /// No description provided for @navAccounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get navAccounts;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @addTransaction.
  ///
  /// In en, this message translates to:
  /// **'Add transaction'**
  String get addTransaction;

  /// No description provided for @addShort.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addShort;

  /// No description provided for @menu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get menu;

  /// No description provided for @menuOnDevice.
  ///
  /// In en, this message translates to:
  /// **'Your nest lives on this device'**
  String get menuOnDevice;

  /// No description provided for @hideAmounts.
  ///
  /// In en, this message translates to:
  /// **'Hide amounts'**
  String get hideAmounts;

  /// No description provided for @showAmounts.
  ///
  /// In en, this message translates to:
  /// **'Show amounts'**
  String get showAmounts;

  /// No description provided for @signInTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get signInTitle;

  /// No description provided for @signInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Log in to pick up your nest right where you left it.'**
  String get signInSubtitle;

  /// No description provided for @backupSignInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Log in or create an account, then Perch moves this device\'s data into it.'**
  String get backupSignInSubtitle;

  /// No description provided for @authEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authEmail;

  /// No description provided for @authPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get authPassword;

  /// No description provided for @authShowPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get authShowPassword;

  /// No description provided for @authHidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get authHidePassword;

  /// No description provided for @authLogIn.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get authLogIn;

  /// No description provided for @authForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get authForgotPassword;

  /// No description provided for @authNoAccount.
  ///
  /// In en, this message translates to:
  /// **'New to Perch?'**
  String get authNoAccount;

  /// No description provided for @authCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get authCreateAccount;

  /// No description provided for @createAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get createAccountTitle;

  /// No description provided for @createAccountEmailIntro.
  ///
  /// In en, this message translates to:
  /// **'Start with your email. Perch sends a code to check it\'s yours.'**
  String get createAccountEmailIntro;

  /// No description provided for @createAccountPasswordIntro.
  ///
  /// In en, this message translates to:
  /// **'Last step: choose a password for your account.'**
  String get createAccountPasswordIntro;

  /// No description provided for @createAccountFinish.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccountFinish;

  /// No description provided for @resetPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset password'**
  String get resetPasswordTitle;

  /// No description provided for @resetPasswordEmailIntro.
  ///
  /// In en, this message translates to:
  /// **'Enter your email and Perch sends a code to reset your password.'**
  String get resetPasswordEmailIntro;

  /// No description provided for @resetPasswordNewIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose a new password.'**
  String get resetPasswordNewIntro;

  /// No description provided for @resetPasswordFinish.
  ///
  /// In en, this message translates to:
  /// **'Save password'**
  String get resetPasswordFinish;

  /// No description provided for @authSendCode.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get authSendCode;

  /// No description provided for @authCodeIntro.
  ///
  /// In en, this message translates to:
  /// **'Enter the code sent to {email}. It works for a few minutes.'**
  String authCodeIntro(String email);

  /// No description provided for @authCode.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get authCode;

  /// No description provided for @authCheckCode.
  ///
  /// In en, this message translates to:
  /// **'Check code'**
  String get authCheckCode;

  /// No description provided for @authSendNewCode.
  ///
  /// In en, this message translates to:
  /// **'Send a new code'**
  String get authSendNewCode;

  /// No description provided for @authNewCodeSent.
  ///
  /// In en, this message translates to:
  /// **'New code sent.'**
  String get authNewCodeSent;

  /// No description provided for @authNewPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get authNewPassword;

  /// No description provided for @authPasswordRule.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters, no spaces at the start or end.'**
  String get authPasswordRule;

  /// No description provided for @authEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'That doesn\'t look like an email. Check it and try again.'**
  String get authEmailInvalid;

  /// No description provided for @authPasswordMissing.
  ///
  /// In en, this message translates to:
  /// **'Enter your password.'**
  String get authPasswordMissing;

  /// No description provided for @authPasswordTooWeak.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters, with no spaces at the start or end.'**
  String get authPasswordTooWeak;

  /// No description provided for @authCodeMissing.
  ///
  /// In en, this message translates to:
  /// **'Enter the code.'**
  String get authCodeMissing;

  /// No description provided for @authWrongCredentials.
  ///
  /// In en, this message translates to:
  /// **'Wrong email or password. Check them and try again.'**
  String get authWrongCredentials;

  /// No description provided for @authTooManyAttempts.
  ///
  /// In en, this message translates to:
  /// **'Too many tries. Wait a few minutes and try again.'**
  String get authTooManyAttempts;

  /// No description provided for @authCodeWrong.
  ///
  /// In en, this message translates to:
  /// **'That code didn\'t work. Check it and try again.'**
  String get authCodeWrong;

  /// No description provided for @createAccountCodeWrong.
  ///
  /// In en, this message translates to:
  /// **'That code didn\'t work. Check it, or log in if you already have an account.'**
  String get createAccountCodeWrong;

  /// No description provided for @authCodeExpired.
  ///
  /// In en, this message translates to:
  /// **'That code expired. Send a new one and try again.'**
  String get authCodeExpired;

  /// No description provided for @authPasswordRejected.
  ///
  /// In en, this message translates to:
  /// **'That password can\'t be used. Choose another and try again.'**
  String get authPasswordRejected;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @signOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get signOutTitle;

  /// No description provided for @signOutMessage.
  ///
  /// In en, this message translates to:
  /// **'Your nest is safely backed up — sign back in any time to pick up where you left off. Choose what happens to the copy on this device.'**
  String get signOutMessage;

  /// No description provided for @signOutKeepData.
  ///
  /// In en, this message translates to:
  /// **'Keep data on this device'**
  String get signOutKeepData;

  /// No description provided for @signOutClearData.
  ///
  /// In en, this message translates to:
  /// **'Sign out & clear this device'**
  String get signOutClearData;

  /// No description provided for @signOutClearedDone.
  ///
  /// In en, this message translates to:
  /// **'Signed out and this device was cleared.'**
  String get signOutClearedDone;

  /// No description provided for @accountGoneTitle.
  ///
  /// In en, this message translates to:
  /// **'This account isn\'t available anymore'**
  String get accountGoneTitle;

  /// No description provided for @accountGoneMessage.
  ///
  /// In en, this message translates to:
  /// **'The account signed in on this device was deleted or blocked. Your data is still here on this device — export a backup before it\'s cleared, or start fresh without it.'**
  String get accountGoneMessage;

  /// No description provided for @accountGoneExportFirst.
  ///
  /// In en, this message translates to:
  /// **'Export a backup'**
  String get accountGoneExportFirst;

  /// No description provided for @accountGoneSkipExport.
  ///
  /// In en, this message translates to:
  /// **'Clear without exporting'**
  String get accountGoneSkipExport;

  /// No description provided for @deleteConfirmWord.
  ///
  /// In en, this message translates to:
  /// **'DELETE'**
  String get deleteConfirmWord;

  /// No description provided for @deleteMyAccountAction.
  ///
  /// In en, this message translates to:
  /// **'Delete my information from the server'**
  String get deleteMyAccountAction;

  /// No description provided for @deleteMyAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete my account?'**
  String get deleteMyAccountTitle;

  /// No description provided for @deleteMyAccountMessage.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes your account and everything in it — every account, transaction, budget, and plan. There\'s no undo.'**
  String get deleteMyAccountMessage;

  /// No description provided for @deleteConfirmLabel.
  ///
  /// In en, this message translates to:
  /// **'Type {word} to confirm'**
  String deleteConfirmLabel(String word);

  /// No description provided for @deleteMyAccountExportFirst.
  ///
  /// In en, this message translates to:
  /// **'Export a backup, then delete'**
  String get deleteMyAccountExportFirst;

  /// No description provided for @deleteMyAccountSkipExport.
  ///
  /// In en, this message translates to:
  /// **'Delete without exporting'**
  String get deleteMyAccountSkipExport;

  /// No description provided for @deleteMyAccountDone.
  ///
  /// In en, this message translates to:
  /// **'Your account has been deleted.'**
  String get deleteMyAccountDone;

  /// No description provided for @clearDeviceAction.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get clearDeviceAction;

  /// No description provided for @clearDeviceTitle.
  ///
  /// In en, this message translates to:
  /// **'Start over on this device?'**
  String get clearDeviceTitle;

  /// No description provided for @clearDeviceMessage.
  ///
  /// In en, this message translates to:
  /// **'This clears everything on this device — every account, transaction, budget, and plan. There\'s no undo, and nothing is backed up anywhere unless you export first.'**
  String get clearDeviceMessage;

  /// No description provided for @clearDeviceExportFirst.
  ///
  /// In en, this message translates to:
  /// **'Export a backup, then clear'**
  String get clearDeviceExportFirst;

  /// No description provided for @clearDeviceSkipExport.
  ///
  /// In en, this message translates to:
  /// **'Clear without exporting'**
  String get clearDeviceSkipExport;

  /// No description provided for @clearDeviceDone.
  ///
  /// In en, this message translates to:
  /// **'This device has been reset.'**
  String get clearDeviceDone;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Perch'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your money, at home on this device. No account needed, everything lives here until you decide to back it up.'**
  String get welcomeSubtitle;

  /// No description provided for @welcomeStartOnDevice.
  ///
  /// In en, this message translates to:
  /// **'Start on this device'**
  String get welcomeStartOnDevice;

  /// No description provided for @welcomeSignIn.
  ///
  /// In en, this message translates to:
  /// **'I have an account'**
  String get welcomeSignIn;

  /// No description provided for @backupSection.
  ///
  /// In en, this message translates to:
  /// **'Back up & sync'**
  String get backupSection;

  /// No description provided for @backupGuestPitch.
  ///
  /// In en, this message translates to:
  /// **'Perch works fully on this device. Create an account to keep a copy safe and use your nest on other devices.'**
  String get backupGuestPitch;

  /// No description provided for @backupStart.
  ///
  /// In en, this message translates to:
  /// **'Back up this device'**
  String get backupStart;

  /// No description provided for @backupAdoptTitle.
  ///
  /// In en, this message translates to:
  /// **'Move your data into this account?'**
  String get backupAdoptTitle;

  /// No description provided for @backupAdoptMessage.
  ///
  /// In en, this message translates to:
  /// **'Everything you\'ve tracked on this device will be uploaded to your account, and this device will stay in sync from now on.'**
  String get backupAdoptMessage;

  /// No description provided for @backupAdoptConfirm.
  ///
  /// In en, this message translates to:
  /// **'Move my data'**
  String get backupAdoptConfirm;

  /// No description provided for @backupSyncNow.
  ///
  /// In en, this message translates to:
  /// **'Sync now'**
  String get backupSyncNow;

  /// No description provided for @backupSynced.
  ///
  /// In en, this message translates to:
  /// **'Backed up & syncing'**
  String get backupSynced;

  /// No description provided for @backupNeverSynced.
  ///
  /// In en, this message translates to:
  /// **'Not synced yet'**
  String get backupNeverSynced;

  /// No description provided for @backupLastSynced.
  ///
  /// In en, this message translates to:
  /// **'Last synced {when}'**
  String backupLastSynced(String when);

  /// No description provided for @backupPending.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 change waiting to sync} other{{count} changes waiting to sync}}'**
  String backupPending(int count);

  /// No description provided for @backupUpToDate.
  ///
  /// In en, this message translates to:
  /// **'Everything is backed up'**
  String get backupUpToDate;

  /// No description provided for @syncSignedOutKeepCopy.
  ///
  /// In en, this message translates to:
  /// **'Signed out. Your data stays on this device.'**
  String get syncSignedOutKeepCopy;

  /// No description provided for @dataSection.
  ///
  /// In en, this message translates to:
  /// **'Export & import'**
  String get dataSection;

  /// No description provided for @exportData.
  ///
  /// In en, this message translates to:
  /// **'Export to JSON'**
  String get exportData;

  /// No description provided for @exportDataHint.
  ///
  /// In en, this message translates to:
  /// **'Save a copy of everything in one file.'**
  String get exportDataHint;

  /// No description provided for @importData.
  ///
  /// In en, this message translates to:
  /// **'Import from JSON'**
  String get importData;

  /// No description provided for @importDataHint.
  ///
  /// In en, this message translates to:
  /// **'Adds everything in a Perch export as new entries, never touches what you have.'**
  String get importDataHint;

  /// No description provided for @importConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Import this file?'**
  String get importConfirmTitle;

  /// No description provided for @importConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Everything in the file is added to your nest as new entries, nothing you already have is changed or deleted. Importing the same file twice adds it twice.'**
  String get importConfirmMessage;

  /// No description provided for @importAction.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get importAction;

  /// No description provided for @exportDone.
  ///
  /// In en, this message translates to:
  /// **'Export saved.'**
  String get exportDone;

  /// No description provided for @importInvalidFile.
  ///
  /// In en, this message translates to:
  /// **'That file doesn\'t look like a Perch export.'**
  String get importInvalidFile;

  /// No description provided for @importSummaryAdded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 entry added.} other{{count} entries added.}}'**
  String importSummaryAdded(int count);

  /// No description provided for @importSummaryWithSkipped.
  ///
  /// In en, this message translates to:
  /// **'{imported, plural, =1{1 entry added} other{{imported} entries added}}; {skipped, plural, =1{1 couldn\'t come along} other{{skipped} couldn\'t come along}}.'**
  String importSummaryWithSkipped(int imported, int skipped);

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get goodMorning;

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get goodAfternoon;

  /// No description provided for @goodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get goodEvening;

  /// No description provided for @bootstrapErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load your settings'**
  String get bootstrapErrorTitle;

  /// No description provided for @onboardingNameTitle.
  ///
  /// In en, this message translates to:
  /// **'What should we call you?'**
  String get onboardingNameTitle;

  /// No description provided for @onboardingNameSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'ll use this to greet you around Perch.'**
  String get onboardingNameSubtitle;

  /// No description provided for @onboardingNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get onboardingNameHint;

  /// No description provided for @onboardingNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Tell us what to call you first.'**
  String get onboardingNameRequired;

  /// No description provided for @onboardingCurrencyTitle.
  ///
  /// In en, this message translates to:
  /// **'Which currency is home base?'**
  String get onboardingCurrencyTitle;

  /// No description provided for @onboardingCurrencySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Totals across every account convert into this currency. You can add and edit the USD rate later in Settings.'**
  String get onboardingCurrencySubtitle;

  /// No description provided for @onboardingCurrencyHnl.
  ///
  /// In en, this message translates to:
  /// **'HNL (Lempira)'**
  String get onboardingCurrencyHnl;

  /// No description provided for @onboardingCurrencyHnlHint.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get onboardingCurrencyHnlHint;

  /// No description provided for @onboardingCurrencyUsd.
  ///
  /// In en, this message translates to:
  /// **'USD (Dollar)'**
  String get onboardingCurrencyUsd;

  /// No description provided for @onboardingBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get onboardingBack;

  /// No description provided for @onboardingContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get onboardingContinue;

  /// No description provided for @onboardingStart.
  ///
  /// In en, this message translates to:
  /// **'Start my nest'**
  String get onboardingStart;

  /// No description provided for @onboardingImportInstead.
  ///
  /// In en, this message translates to:
  /// **'Have a backup? Import it instead'**
  String get onboardingImportInstead;

  /// No description provided for @onboardingImportIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Imported, but that file didn\'t include your profile — finish setting up below.'**
  String get onboardingImportIncomplete;

  /// No description provided for @errorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the server. Check your connection and try again.'**
  String get errorNetwork;

  /// No description provided for @errorServer.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong on our side. Please try again.'**
  String get errorServer;

  /// No description provided for @errorAuth.
  ///
  /// In en, this message translates to:
  /// **'Your session expired. Please sign in again.'**
  String get errorAuth;

  /// No description provided for @errorUnexpected.
  ///
  /// In en, this message translates to:
  /// **'Something unexpected happened. Try again.'**
  String get errorUnexpected;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loading;

  /// No description provided for @ofTotal.
  ///
  /// In en, this message translates to:
  /// **'of {total}'**
  String ofTotal(String total);

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @typeExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get typeExpense;

  /// No description provided for @typeIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get typeIncome;

  /// No description provided for @typeTransfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get typeTransfer;

  /// No description provided for @activityIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get activityIncome;

  /// No description provided for @activityExpenses.
  ///
  /// In en, this message translates to:
  /// **'Expenses'**
  String get activityExpenses;

  /// No description provided for @activityNet.
  ///
  /// In en, this message translates to:
  /// **'Net'**
  String get activityNet;

  /// No description provided for @previousMonth.
  ///
  /// In en, this message translates to:
  /// **'Previous month'**
  String get previousMonth;

  /// No description provided for @nextMonth.
  ///
  /// In en, this message translates to:
  /// **'Next month'**
  String get nextMonth;

  /// No description provided for @backToThisMonth.
  ///
  /// In en, this message translates to:
  /// **'Back to this month'**
  String get backToThisMonth;

  /// No description provided for @searchNotes.
  ///
  /// In en, this message translates to:
  /// **'Search notes'**
  String get searchNotes;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @filterAllAccounts.
  ///
  /// In en, this message translates to:
  /// **'All accounts'**
  String get filterAllAccounts;

  /// No description provided for @filterAllCategories.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get filterAllCategories;

  /// No description provided for @filterAllTypes.
  ///
  /// In en, this message translates to:
  /// **'All types'**
  String get filterAllTypes;

  /// No description provided for @clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get clearFilters;

  /// No description provided for @activityEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'A fresh month'**
  String get activityEmptyTitle;

  /// No description provided for @activityEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Nothing recorded yet. Add your first entry and Perch will keep the running story.'**
  String get activityEmptyMessage;

  /// No description provided for @activityFilteredEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No matches this month'**
  String get activityFilteredEmptyTitle;

  /// No description provided for @activityFilteredEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Nothing fits those filters, try clearing one or two.'**
  String get activityFilteredEmptyMessage;

  /// No description provided for @newEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'New entry'**
  String get newEntryTitle;

  /// No description provided for @editEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit entry'**
  String get editEntryTitle;

  /// No description provided for @amountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amountLabel;

  /// No description provided for @amountHint.
  ///
  /// In en, this message translates to:
  /// **'0.00'**
  String get amountHint;

  /// No description provided for @amountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount greater than zero.'**
  String get amountInvalid;

  /// No description provided for @accountLabel.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get accountLabel;

  /// No description provided for @fromAccountLabel.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get fromAccountLabel;

  /// No description provided for @toAccountLabel.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get toAccountLabel;

  /// No description provided for @receivedInLabel.
  ///
  /// In en, this message translates to:
  /// **'Received in {currency}'**
  String receivedInLabel(String currency);

  /// No description provided for @receivedInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter the amount that arrived.'**
  String get receivedInvalid;

  /// No description provided for @conversionRateNote.
  ///
  /// In en, this message translates to:
  /// **'Different currencies, tell Perch how much {to} arrived for the {from} you sent.'**
  String conversionRateNote(String from, String to);

  /// No description provided for @categoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get categoryLabel;

  /// No description provided for @dateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateLabel;

  /// No description provided for @pickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get pickDate;

  /// No description provided for @noteLabel.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get noteLabel;

  /// No description provided for @noteHint.
  ///
  /// In en, this message translates to:
  /// **'Add a note (optional)'**
  String get noteHint;

  /// No description provided for @saveEntry.
  ///
  /// In en, this message translates to:
  /// **'Save entry'**
  String get saveEntry;

  /// No description provided for @entrySaved.
  ///
  /// In en, this message translates to:
  /// **'Entry saved.'**
  String get entrySaved;

  /// No description provided for @entryDeleted.
  ///
  /// In en, this message translates to:
  /// **'Entry deleted.'**
  String get entryDeleted;

  /// No description provided for @deleteEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this entry?'**
  String get deleteEntryTitle;

  /// No description provided for @deleteEntryAction.
  ///
  /// In en, this message translates to:
  /// **'Delete entry'**
  String get deleteEntryAction;

  /// No description provided for @deleteEntryMessage.
  ///
  /// In en, this message translates to:
  /// **'It will leave your balances and totals. This can\'t be undone.'**
  String get deleteEntryMessage;

  /// No description provided for @needAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Add an account first'**
  String get needAccountTitle;

  /// No description provided for @needAccountMessage.
  ///
  /// In en, this message translates to:
  /// **'Entries live in an account. Create your first one to start recording.'**
  String get needAccountMessage;

  /// No description provided for @transferNeedsTwoAccounts.
  ///
  /// In en, this message translates to:
  /// **'Transfers move money between two accounts, add another account first.'**
  String get transferNeedsTwoAccounts;

  /// No description provided for @homeNetWorth.
  ///
  /// In en, this message translates to:
  /// **'Everything you have'**
  String get homeNetWorth;

  /// No description provided for @homeNetThisMonth.
  ///
  /// In en, this message translates to:
  /// **'this month'**
  String get homeNetThisMonth;

  /// No description provided for @homeBudgetsLeft.
  ///
  /// In en, this message translates to:
  /// **'Budgets left'**
  String get homeBudgetsLeft;

  /// No description provided for @homeThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get homeThisMonth;

  /// No description provided for @homeAccounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get homeAccounts;

  /// No description provided for @homeRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent entries'**
  String get homeRecent;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @homeNoRecent.
  ///
  /// In en, this message translates to:
  /// **'Your latest entries will perch here once you add a few.'**
  String get homeNoRecent;

  /// No description provided for @accountsTitle.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get accountsTitle;

  /// No description provided for @acrossAllAccounts.
  ///
  /// In en, this message translates to:
  /// **'Across all accounts'**
  String get acrossAllAccounts;

  /// No description provided for @addAccount.
  ///
  /// In en, this message translates to:
  /// **'Add account'**
  String get addAccount;

  /// No description provided for @accountsPickTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick an account'**
  String get accountsPickTitle;

  /// No description provided for @accountsPickMessage.
  ///
  /// In en, this message translates to:
  /// **'Its balance and entries show up here.'**
  String get accountsPickMessage;

  /// No description provided for @newAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'New account'**
  String get newAccountTitle;

  /// No description provided for @editAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit account'**
  String get editAccountTitle;

  /// No description provided for @accountNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get accountNameLabel;

  /// No description provided for @accountNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. BAC checking'**
  String get accountNameHint;

  /// No description provided for @accountNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Give the account a name.'**
  String get accountNameRequired;

  /// No description provided for @accountTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get accountTypeLabel;

  /// No description provided for @accountTypeChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking'**
  String get accountTypeChecking;

  /// No description provided for @accountTypeSavings.
  ///
  /// In en, this message translates to:
  /// **'Savings'**
  String get accountTypeSavings;

  /// No description provided for @accountTypeCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get accountTypeCash;

  /// No description provided for @accountTypeCard.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get accountTypeCard;

  /// No description provided for @accountCurrencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get accountCurrencyLabel;

  /// No description provided for @accountCurrencyLocked.
  ///
  /// In en, this message translates to:
  /// **'The currency is set when an account is created.'**
  String get accountCurrencyLocked;

  /// No description provided for @openingBalanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Opening balance'**
  String get openingBalanceLabel;

  /// No description provided for @openingDateLabel.
  ///
  /// In en, this message translates to:
  /// **'As of'**
  String get openingDateLabel;

  /// No description provided for @openingBalanceHelp.
  ///
  /// In en, this message translates to:
  /// **'The balance this account starts from, no history needed.'**
  String get openingBalanceHelp;

  /// No description provided for @openingBalanceInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter the starting balance.'**
  String get openingBalanceInvalid;

  /// No description provided for @accountIconLabel.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get accountIconLabel;

  /// No description provided for @accountColorLabel.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get accountColorLabel;

  /// No description provided for @archivedLabel.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get archivedLabel;

  /// No description provided for @archiveHelp.
  ///
  /// In en, this message translates to:
  /// **'Archived accounts keep their history and stay in your net worth, but step out of the way.'**
  String get archiveHelp;

  /// No description provided for @archivedSection.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get archivedSection;

  /// No description provided for @accountSaved.
  ///
  /// In en, this message translates to:
  /// **'Account saved.'**
  String get accountSaved;

  /// No description provided for @accountDeleted.
  ///
  /// In en, this message translates to:
  /// **'Account deleted.'**
  String get accountDeleted;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this account?'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountAction.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccountAction;

  /// No description provided for @saveAccount.
  ///
  /// In en, this message translates to:
  /// **'Save account'**
  String get saveAccount;

  /// No description provided for @deleteAccountMessage.
  ///
  /// In en, this message translates to:
  /// **'Its entries go with it; transfers other accounts received stay put. If you might come back to it, archive it instead.'**
  String get deleteAccountMessage;

  /// No description provided for @accountsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your nest starts here'**
  String get accountsEmptyTitle;

  /// No description provided for @accountsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Add each place your money lives, bank, savings, cash, with the balance it holds today.'**
  String get accountsEmptyMessage;

  /// No description provided for @startedAt.
  ///
  /// In en, this message translates to:
  /// **'Started at {amount} on {date}'**
  String startedAt(String amount, String date);

  /// No description provided for @budgetsTitle.
  ///
  /// In en, this message translates to:
  /// **'Budgets'**
  String get budgetsTitle;

  /// No description provided for @budgetsLeftToSpend.
  ///
  /// In en, this message translates to:
  /// **'Left to spend'**
  String get budgetsLeftToSpend;

  /// No description provided for @budgetsLeftToSpendIn.
  ///
  /// In en, this message translates to:
  /// **'Left to spend in {month}'**
  String budgetsLeftToSpendIn(String month);

  /// No description provided for @daysToGo.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{last day of the month} other{{days} days to go}}'**
  String daysToGo(int days);

  /// No description provided for @saveBudget.
  ///
  /// In en, this message translates to:
  /// **'Save budget'**
  String get saveBudget;

  /// No description provided for @budgetLeft.
  ///
  /// In en, this message translates to:
  /// **'{amount} left'**
  String budgetLeft(String amount);

  /// No description provided for @budgetOver.
  ///
  /// In en, this message translates to:
  /// **'{amount} over'**
  String budgetOver(String amount);

  /// No description provided for @budgetSpentOf.
  ///
  /// In en, this message translates to:
  /// **'{spent} of {budget}'**
  String budgetSpentOf(String spent, String budget);

  /// No description provided for @budgetsNotBudgeted.
  ///
  /// In en, this message translates to:
  /// **'Not budgeted yet'**
  String get budgetsNotBudgeted;

  /// No description provided for @budgetsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Give your months a shape'**
  String get budgetsEmptyTitle;

  /// No description provided for @budgetsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Set a monthly amount for a category and Perch will show how much room is left, no scolding, just the number.'**
  String get budgetsEmptyMessage;

  /// No description provided for @setBudget.
  ///
  /// In en, this message translates to:
  /// **'Set budget'**
  String get setBudget;

  /// No description provided for @editBudget.
  ///
  /// In en, this message translates to:
  /// **'Edit budget'**
  String get editBudget;

  /// No description provided for @budgetAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Monthly amount'**
  String get budgetAmountLabel;

  /// No description provided for @budgetAmountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount above zero.'**
  String get budgetAmountInvalid;

  /// No description provided for @removeBudget.
  ///
  /// In en, this message translates to:
  /// **'Remove budget'**
  String get removeBudget;

  /// No description provided for @budgetSaved.
  ///
  /// In en, this message translates to:
  /// **'Budget saved.'**
  String get budgetSaved;

  /// No description provided for @budgetRemoved.
  ///
  /// In en, this message translates to:
  /// **'Budget removed.'**
  String get budgetRemoved;

  /// No description provided for @spentThisMonth.
  ///
  /// In en, this message translates to:
  /// **'{amount} spent this month'**
  String spentThisMonth(String amount);

  /// No description provided for @plansTitle.
  ///
  /// In en, this message translates to:
  /// **'Plans'**
  String get plansTitle;

  /// No description provided for @plansEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Dream a little'**
  String get plansEmptyTitle;

  /// No description provided for @plansEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Create a plan: a trip, a laptop, a rainy-day fund, and watch it fill up bit by bit.'**
  String get plansEmptyMessage;

  /// No description provided for @addPlan.
  ///
  /// In en, this message translates to:
  /// **'New plan'**
  String get addPlan;

  /// No description provided for @newPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'New plan'**
  String get newPlanTitle;

  /// No description provided for @editPlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit plan'**
  String get editPlanTitle;

  /// No description provided for @planNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get planNameLabel;

  /// No description provided for @planNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. December trip'**
  String get planNameHint;

  /// No description provided for @planNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Give the plan a name.'**
  String get planNameRequired;

  /// No description provided for @planTargetLabel.
  ///
  /// In en, this message translates to:
  /// **'Target amount'**
  String get planTargetLabel;

  /// No description provided for @planTargetInvalid.
  ///
  /// In en, this message translates to:
  /// **'Set a target above zero.'**
  String get planTargetInvalid;

  /// No description provided for @planTargetDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Target date (optional)'**
  String get planTargetDateLabel;

  /// No description provided for @planClearTargetDate.
  ///
  /// In en, this message translates to:
  /// **'No target date'**
  String get planClearTargetDate;

  /// No description provided for @planIconLabel.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get planIconLabel;

  /// No description provided for @planNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get planNoteLabel;

  /// No description provided for @planArchiveHelp.
  ///
  /// In en, this message translates to:
  /// **'Archived plans keep their history but step out of the main list.'**
  String get planArchiveHelp;

  /// No description provided for @planSaved.
  ///
  /// In en, this message translates to:
  /// **'Plan saved.'**
  String get planSaved;

  /// No description provided for @planDeleted.
  ///
  /// In en, this message translates to:
  /// **'Plan deleted.'**
  String get planDeleted;

  /// No description provided for @deletePlanTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this plan?'**
  String get deletePlanTitle;

  /// No description provided for @deletePlanAction.
  ///
  /// In en, this message translates to:
  /// **'Delete plan'**
  String get deletePlanAction;

  /// No description provided for @savePlan.
  ///
  /// In en, this message translates to:
  /// **'Save plan'**
  String get savePlan;

  /// No description provided for @deletePlanMessage.
  ///
  /// In en, this message translates to:
  /// **'Its contribution history goes with it. If it might come back, archive it instead.'**
  String get deletePlanMessage;

  /// No description provided for @savedOfTarget.
  ///
  /// In en, this message translates to:
  /// **'{saved} of {target}'**
  String savedOfTarget(String saved, String target);

  /// No description provided for @planReached.
  ///
  /// In en, this message translates to:
  /// **'Reached. Nicely done.'**
  String get planReached;

  /// No description provided for @plansSavedSoFar.
  ///
  /// In en, this message translates to:
  /// **'Saved across your plans'**
  String get plansSavedSoFar;

  /// No description provided for @plansPickTitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a plan'**
  String get plansPickTitle;

  /// No description provided for @plansPickMessage.
  ///
  /// In en, this message translates to:
  /// **'Its progress and history show up here.'**
  String get plansPickMessage;

  /// No description provided for @planToGo.
  ///
  /// In en, this message translates to:
  /// **'{amount} to go'**
  String planToGo(String amount);

  /// No description provided for @planMonthlyPace.
  ///
  /// In en, this message translates to:
  /// **'{amount} a month reaches {month}'**
  String planMonthlyPace(String amount, String month);

  /// No description provided for @addContribution.
  ///
  /// In en, this message translates to:
  /// **'Add money'**
  String get addContribution;

  /// No description provided for @contributionSaved.
  ///
  /// In en, this message translates to:
  /// **'Added to the plan.'**
  String get contributionSaved;

  /// No description provided for @contributionDeleted.
  ///
  /// In en, this message translates to:
  /// **'Contribution removed.'**
  String get contributionDeleted;

  /// No description provided for @deleteContributionTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove this contribution?'**
  String get deleteContributionTitle;

  /// No description provided for @deleteContributionAction.
  ///
  /// In en, this message translates to:
  /// **'Remove contribution'**
  String get deleteContributionAction;

  /// No description provided for @deleteContributionMessage.
  ///
  /// In en, this message translates to:
  /// **'It will leave the plan\'s progress.'**
  String get deleteContributionMessage;

  /// No description provided for @contributionsHeader.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get contributionsHeader;

  /// No description provided for @noContributions.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet, add the first bit.'**
  String get noContributions;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @profileSection.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileSection;

  /// No description provided for @saveProfile.
  ///
  /// In en, this message translates to:
  /// **'Save profile'**
  String get saveProfile;

  /// No description provided for @saveRate.
  ///
  /// In en, this message translates to:
  /// **'Save rate'**
  String get saveRate;

  /// No description provided for @dangerZone.
  ///
  /// In en, this message translates to:
  /// **'Danger zone'**
  String get dangerZone;

  /// No description provided for @currencyHnlLabel.
  ///
  /// In en, this message translates to:
  /// **'L · HNL'**
  String get currencyHnlLabel;

  /// No description provided for @currencyUsdLabel.
  ///
  /// In en, this message translates to:
  /// **'\$ · USD'**
  String get currencyUsdLabel;

  /// No description provided for @displayNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get displayNameLabel;

  /// No description provided for @baseCurrencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Base currency'**
  String get baseCurrencyLabel;

  /// No description provided for @baseCurrencyHelp.
  ///
  /// In en, this message translates to:
  /// **'Totals everywhere convert into this currency.'**
  String get baseCurrencyHelp;

  /// No description provided for @settingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Settings saved.'**
  String get settingsSaved;

  /// No description provided for @exchangeRateSection.
  ///
  /// In en, this message translates to:
  /// **'Exchange rate'**
  String get exchangeRateSection;

  /// No description provided for @ratePerUnit.
  ///
  /// In en, this message translates to:
  /// **'{base} per 1 {quote}'**
  String ratePerUnit(String base, String quote);

  /// No description provided for @exchangeRateHelp.
  ///
  /// In en, this message translates to:
  /// **'Used to convert between your currencies, set it to the rate you actually get.'**
  String get exchangeRateHelp;

  /// No description provided for @rateSaved.
  ///
  /// In en, this message translates to:
  /// **'Rate saved.'**
  String get rateSaved;

  /// No description provided for @rateInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a rate above zero.'**
  String get rateInvalid;

  /// No description provided for @recurringSection.
  ///
  /// In en, this message translates to:
  /// **'Recurring'**
  String get recurringSection;

  /// No description provided for @recurringManage.
  ///
  /// In en, this message translates to:
  /// **'Recurring entries'**
  String get recurringManage;

  /// No description provided for @recurringManageHint.
  ///
  /// In en, this message translates to:
  /// **'Salary, rent, subscriptions'**
  String get recurringManageHint;

  /// No description provided for @recurringTitle.
  ///
  /// In en, this message translates to:
  /// **'Recurring entries'**
  String get recurringTitle;

  /// No description provided for @recurringEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Set it and forget it'**
  String get recurringEmptyTitle;

  /// No description provided for @recurringEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Salary, rent, subscriptions, Perch can post them for you, or remind you when they\'re due.'**
  String get recurringEmptyMessage;

  /// No description provided for @addRule.
  ///
  /// In en, this message translates to:
  /// **'New recurring entry'**
  String get addRule;

  /// No description provided for @newRuleTitle.
  ///
  /// In en, this message translates to:
  /// **'New recurring entry'**
  String get newRuleTitle;

  /// No description provided for @editRuleTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit recurring entry'**
  String get editRuleTitle;

  /// No description provided for @ruleDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get ruleDescriptionLabel;

  /// No description provided for @ruleDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Rent'**
  String get ruleDescriptionHint;

  /// No description provided for @ruleDescriptionRequired.
  ///
  /// In en, this message translates to:
  /// **'Give it a description.'**
  String get ruleDescriptionRequired;

  /// No description provided for @frequencyLabel.
  ///
  /// In en, this message translates to:
  /// **'Repeats'**
  String get frequencyLabel;

  /// No description provided for @frequencyWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get frequencyWeekly;

  /// No description provided for @frequencyBiweekly.
  ///
  /// In en, this message translates to:
  /// **'Every 2 weeks'**
  String get frequencyBiweekly;

  /// No description provided for @frequencyMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get frequencyMonthly;

  /// No description provided for @frequencyYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get frequencyYearly;

  /// No description provided for @nextDueLabel.
  ///
  /// In en, this message translates to:
  /// **'Next due'**
  String get nextDueLabel;

  /// No description provided for @endDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Ends (optional)'**
  String get endDateLabel;

  /// No description provided for @noEndDate.
  ///
  /// In en, this message translates to:
  /// **'No end date'**
  String get noEndDate;

  /// No description provided for @foreignPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Priced in {currency}'**
  String foreignPriceLabel(String currency);

  /// No description provided for @foreignPriceHelp.
  ///
  /// In en, this message translates to:
  /// **'For subscriptions billed in {currency}, like Netflix. Perch reminds you when it\'s due and you confirm the exact amount charged that day, since the rate moves.'**
  String foreignPriceHelp(String currency);

  /// No description provided for @foreignAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'{currency} price'**
  String foreignAmountLabel(String currency);

  /// No description provided for @autoPostLabel.
  ///
  /// In en, this message translates to:
  /// **'Post automatically'**
  String get autoPostLabel;

  /// No description provided for @autoPostHelp.
  ///
  /// In en, this message translates to:
  /// **'Off means Perch asks you to confirm on the day.'**
  String get autoPostHelp;

  /// No description provided for @autoPostForeignPriceHelp.
  ///
  /// In en, this message translates to:
  /// **'Not available here — the exact amount is confirmed by hand each time, since it\'s priced in another currency.'**
  String get autoPostForeignPriceHelp;

  /// No description provided for @activeLabel.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get activeLabel;

  /// No description provided for @activeHelp.
  ///
  /// In en, this message translates to:
  /// **'Paused rules keep their place but stop posting.'**
  String get activeHelp;

  /// No description provided for @ruleSaved.
  ///
  /// In en, this message translates to:
  /// **'Rule saved.'**
  String get ruleSaved;

  /// No description provided for @ruleDeleted.
  ///
  /// In en, this message translates to:
  /// **'Rule deleted.'**
  String get ruleDeleted;

  /// No description provided for @deleteRuleTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this rule?'**
  String get deleteRuleTitle;

  /// No description provided for @deleteRuleAction.
  ///
  /// In en, this message translates to:
  /// **'Delete rule'**
  String get deleteRuleAction;

  /// No description provided for @saveRule.
  ///
  /// In en, this message translates to:
  /// **'Save rule'**
  String get saveRule;

  /// No description provided for @deleteRuleMessage.
  ///
  /// In en, this message translates to:
  /// **'Entries it already posted stay in your history.'**
  String get deleteRuleMessage;

  /// No description provided for @pausedLabel.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get pausedLabel;

  /// No description provided for @nextDueOn.
  ///
  /// In en, this message translates to:
  /// **'next {date}'**
  String nextDueOn(String date);

  /// No description provided for @statsInVsOut.
  ///
  /// In en, this message translates to:
  /// **'Six months of in and out'**
  String get statsInVsOut;

  /// No description provided for @statsYouSpent.
  ///
  /// In en, this message translates to:
  /// **'You spent {amount}'**
  String statsYouSpent(String amount);

  /// No description provided for @statsLessThan.
  ///
  /// In en, this message translates to:
  /// **'{amount} less than {month}. Nice.'**
  String statsLessThan(String amount, String month);

  /// No description provided for @statsMoreThan.
  ///
  /// In en, this message translates to:
  /// **'{amount} more than {month}.'**
  String statsMoreThan(String amount, String month);

  /// No description provided for @statsSameAs.
  ///
  /// In en, this message translates to:
  /// **'About the same as {month}.'**
  String statsSameAs(String month);

  /// No description provided for @statsWhereItWent.
  ///
  /// In en, this message translates to:
  /// **'Where it went'**
  String get statsWhereItWent;

  /// No description provided for @statsOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get statsOther;

  /// No description provided for @statsNoSpending.
  ///
  /// In en, this message translates to:
  /// **'No spending recorded this month.'**
  String get statsNoSpending;

  /// No description provided for @statsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Numbers need a little food'**
  String get statsEmptyTitle;

  /// No description provided for @statsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Add some entries and the pictures will draw themselves.'**
  String get statsEmptyMessage;

  /// No description provided for @dueSection.
  ///
  /// In en, this message translates to:
  /// **'Ready to confirm'**
  String get dueSection;

  /// No description provided for @confirmAction.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirmAction;

  /// No description provided for @skipAction.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skipAction;

  /// No description provided for @confirmedMessage.
  ///
  /// In en, this message translates to:
  /// **'Posted to your ledger.'**
  String get confirmedMessage;

  /// No description provided for @foreignConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s the damage?'**
  String get foreignConfirmTitle;

  /// No description provided for @foreignPriceReferenceTag.
  ///
  /// In en, this message translates to:
  /// **'reference'**
  String get foreignPriceReferenceTag;

  /// No description provided for @foreignConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Reference price: {reference}. Type in what was actually charged.'**
  String foreignConfirmMessage(String reference);

  /// No description provided for @foreignConfirmEstimateNote.
  ///
  /// In en, this message translates to:
  /// **'Estimated from today\'s exchange rate — adjust to match your bank.'**
  String get foreignConfirmEstimateNote;

  /// No description provided for @foreignConfirmRateMissing.
  ///
  /// In en, this message translates to:
  /// **'No exchange rate set, so this starts empty — add one in Settings for an estimate next time.'**
  String get foreignConfirmRateMissing;

  /// No description provided for @skippedMessage.
  ///
  /// In en, this message translates to:
  /// **'Skipped this one.'**
  String get skippedMessage;

  /// No description provided for @webNoticeTitle.
  ///
  /// In en, this message translates to:
  /// **'Perch lives on your device'**
  String get webNoticeTitle;

  /// No description provided for @webNoticeBodyPrimary.
  ///
  /// In en, this message translates to:
  /// **'Perch keeps your money notes in a private nest right on your phone or computer, nothing sits in a browser tab. That\'s by design: your data works offline and stays yours.'**
  String get webNoticeBodyPrimary;

  /// No description provided for @webNoticeBodySecondary.
  ///
  /// In en, this message translates to:
  /// **'To start perching, open the app on your phone or desktop.'**
  String get webNoticeBodySecondary;

  /// No description provided for @spokenPlus.
  ///
  /// In en, this message translates to:
  /// **'plus'**
  String get spokenPlus;

  /// No description provided for @spokenMinus.
  ///
  /// In en, this message translates to:
  /// **'minus'**
  String get spokenMinus;

  /// No description provided for @spokenHidden.
  ///
  /// In en, this message translates to:
  /// **'amount hidden'**
  String get spokenHidden;

  /// No description provided for @spokenCurrencyHnl.
  ///
  /// In en, this message translates to:
  /// **'lempiras'**
  String get spokenCurrencyHnl;

  /// No description provided for @spokenCurrencyUsd.
  ///
  /// In en, this message translates to:
  /// **'dollars'**
  String get spokenCurrencyUsd;

  /// No description provided for @themeModeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get themeModeTooltip;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @languageSection.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSection;

  /// No description provided for @languageTooltip.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTooltip;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get languageSystem;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageSpanish.
  ///
  /// In en, this message translates to:
  /// **'Español'**
  String get languageSpanish;

  /// No description provided for @categoriesSection.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categoriesSection;

  /// No description provided for @categoriesManage.
  ///
  /// In en, this message translates to:
  /// **'Your categories'**
  String get categoriesManage;

  /// No description provided for @categoriesManageHint.
  ///
  /// In en, this message translates to:
  /// **'Add, rename, reorder or tidy up what entries file under.'**
  String get categoriesManageHint;

  /// No description provided for @categoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categoriesTitle;

  /// No description provided for @expenseCategories.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get expenseCategories;

  /// No description provided for @incomeCategories.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get incomeCategories;

  /// No description provided for @archivedCategories.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get archivedCategories;

  /// No description provided for @showArchived.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get showArchived;

  /// No description provided for @hideArchived.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get hideArchived;

  /// No description provided for @addCategory.
  ///
  /// In en, this message translates to:
  /// **'Add category'**
  String get addCategory;

  /// No description provided for @newCategoryChip.
  ///
  /// In en, this message translates to:
  /// **'New category'**
  String get newCategoryChip;

  /// No description provided for @newCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'New category'**
  String get newCategoryTitle;

  /// No description provided for @editCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit category'**
  String get editCategoryTitle;

  /// No description provided for @categoryNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get categoryNameLabel;

  /// No description provided for @categoryNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Give the category a name.'**
  String get categoryNameRequired;

  /// No description provided for @categoryKindLabel.
  ///
  /// In en, this message translates to:
  /// **'Kind'**
  String get categoryKindLabel;

  /// No description provided for @categoryKindExpense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get categoryKindExpense;

  /// No description provided for @categoryKindIncome.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get categoryKindIncome;

  /// No description provided for @categoryIconLabel.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get categoryIconLabel;

  /// No description provided for @categoryIconOption.
  ///
  /// In en, this message translates to:
  /// **'Icon {n} of {of}'**
  String categoryIconOption(int n, int of);

  /// No description provided for @saveCategory.
  ///
  /// In en, this message translates to:
  /// **'Save category'**
  String get saveCategory;

  /// No description provided for @reorderHandle.
  ///
  /// In en, this message translates to:
  /// **'Drag to reorder'**
  String get reorderHandle;

  /// No description provided for @noCategoriesOfKind.
  ///
  /// In en, this message translates to:
  /// **'None yet.'**
  String get noCategoriesOfKind;

  /// No description provided for @categoryArchivedMeta.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get categoryArchivedMeta;

  /// No description provided for @categoryUsageEntries.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 entry} other{{count} entries}}'**
  String categoryUsageEntries(int count);

  /// No description provided for @categoryUsageRules.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 recurring rule} other{{count} recurring rules}}'**
  String categoryUsageRules(int count);

  /// No description provided for @categoryUsageAnd.
  ///
  /// In en, this message translates to:
  /// **'{entries} and {rules}'**
  String categoryUsageAnd(String entries, String rules);

  /// No description provided for @archiveCategoryAction.
  ///
  /// In en, this message translates to:
  /// **'Archive category'**
  String get archiveCategoryAction;

  /// No description provided for @unarchiveCategoryAction.
  ///
  /// In en, this message translates to:
  /// **'Unarchive category'**
  String get unarchiveCategoryAction;

  /// No description provided for @deleteCategoryAction.
  ///
  /// In en, this message translates to:
  /// **'Delete category'**
  String get deleteCategoryAction;

  /// No description provided for @mergeCategoryAction.
  ///
  /// In en, this message translates to:
  /// **'Merge into another'**
  String get mergeCategoryAction;

  /// No description provided for @mergeCategoriesConfirm.
  ///
  /// In en, this message translates to:
  /// **'Merge categories'**
  String get mergeCategoriesConfirm;

  /// No description provided for @archiveCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Archive {name}?'**
  String archiveCategoryTitle(String name);

  /// No description provided for @archiveCategoryMessage.
  ///
  /// In en, this message translates to:
  /// **'It leaves your pickers. Past entries keep the label, and you can unarchive it any time.'**
  String get archiveCategoryMessage;

  /// No description provided for @deleteCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String deleteCategoryTitle(String name);

  /// No description provided for @deleteCategoryMessage.
  ///
  /// In en, this message translates to:
  /// **'Nothing uses it yet. This can\'t be undone.'**
  String get deleteCategoryMessage;

  /// No description provided for @categoryBudgetEnds.
  ///
  /// In en, this message translates to:
  /// **' Its budget ends too.'**
  String get categoryBudgetEnds;

  /// No description provided for @mergePickTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge {name} into…'**
  String mergePickTitle(String name);

  /// No description provided for @mergeNoTargets.
  ///
  /// In en, this message translates to:
  /// **'There is no other category of this kind to merge into.'**
  String get mergeNoTargets;

  /// No description provided for @mergeConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge {from} into {into}?'**
  String mergeConfirmTitle(String from, String into);

  /// No description provided for @mergeConfirmEverything.
  ///
  /// In en, this message translates to:
  /// **'Everything will move to {into}, then {from} is deleted.{budget} This can\'t be undone.'**
  String mergeConfirmEverything(String from, String into, String budget);

  /// No description provided for @mergeConfirmSingle.
  ///
  /// In en, this message translates to:
  /// **'{what} will move to {into}, then {from} is deleted.{budget} This can\'t be undone.'**
  String mergeConfirmSingle(
    String what,
    String from,
    String into,
    String budget,
  );

  /// No description provided for @mergeConfirmMultiple.
  ///
  /// In en, this message translates to:
  /// **'{what} will move to {into}, then {from} is deleted.{budget} This can\'t be undone.'**
  String mergeConfirmMultiple(
    String what,
    String from,
    String into,
    String budget,
  );

  /// No description provided for @mergeBudgetMoves.
  ///
  /// In en, this message translates to:
  /// **' {from}\'s budget moves over too, unless {into} already has one.'**
  String mergeBudgetMoves(String from, String into);

  /// No description provided for @categorySaved.
  ///
  /// In en, this message translates to:
  /// **'Category saved.'**
  String get categorySaved;

  /// No description provided for @categoryArchived.
  ///
  /// In en, this message translates to:
  /// **'Category archived.'**
  String get categoryArchived;

  /// No description provided for @categoryDeleted.
  ///
  /// In en, this message translates to:
  /// **'Category deleted.'**
  String get categoryDeleted;

  /// No description provided for @categoryMerged.
  ///
  /// In en, this message translates to:
  /// **'Merged into {into}.'**
  String categoryMerged(String into);

  /// No description provided for @categoriesReorderFailed.
  ///
  /// In en, this message translates to:
  /// **'Perch couldn\'t save that order. Try again.'**
  String get categoriesReorderFailed;

  /// No description provided for @valOnboardingRequired.
  ///
  /// In en, this message translates to:
  /// **'Run onboarding before using accounts.'**
  String get valOnboardingRequired;

  /// No description provided for @valSettingsNotFound.
  ///
  /// In en, this message translates to:
  /// **'Settings not found; complete setup first.'**
  String get valSettingsNotFound;

  /// No description provided for @valMissingExchangeRate.
  ///
  /// In en, this message translates to:
  /// **'No exchange rate set for {currency}. Add one in Settings first.'**
  String valMissingExchangeRate(String currency);

  /// No description provided for @valUnsupportedCurrency.
  ///
  /// In en, this message translates to:
  /// **'Unsupported currency \"{code}\".'**
  String valUnsupportedCurrency(String code);

  /// No description provided for @valDisplayNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Display name must not be empty.'**
  String get valDisplayNameRequired;

  /// No description provided for @valRateMustBePositive.
  ///
  /// In en, this message translates to:
  /// **'The rate must be greater than zero.'**
  String get valRateMustBePositive;

  /// No description provided for @valAccountNotFound.
  ///
  /// In en, this message translates to:
  /// **'Account not found.'**
  String get valAccountNotFound;

  /// No description provided for @valCategoryNotFound.
  ///
  /// In en, this message translates to:
  /// **'Category not found.'**
  String get valCategoryNotFound;

  /// No description provided for @valCategoryInUse.
  ///
  /// In en, this message translates to:
  /// **'This category has entries or recurring rules. Archive or merge it instead.'**
  String get valCategoryInUse;

  /// No description provided for @valCategoryMergeIntoSelf.
  ///
  /// In en, this message translates to:
  /// **'Pick a different category to merge into.'**
  String get valCategoryMergeIntoSelf;

  /// No description provided for @valCategoryMergeAcrossKinds.
  ///
  /// In en, this message translates to:
  /// **'Categories merge only with others of the same kind.'**
  String get valCategoryMergeAcrossKinds;

  /// No description provided for @valCategoryDuplicate.
  ///
  /// In en, this message translates to:
  /// **'You already have a category called {name}.'**
  String valCategoryDuplicate(String name);

  /// No description provided for @valCategoryNotIncome.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" is not an income category.'**
  String valCategoryNotIncome(String name);

  /// No description provided for @valCategoryNotExpense.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" is not an expense category.'**
  String valCategoryNotExpense(String name);

  /// No description provided for @valInvalidMonth.
  ///
  /// In en, this message translates to:
  /// **'Month must be between 1 and 12.'**
  String get valInvalidMonth;

  /// No description provided for @valAmountMustBePositive.
  ///
  /// In en, this message translates to:
  /// **'Amount must be greater than zero.'**
  String get valAmountMustBePositive;

  /// No description provided for @valTransferNoCategory.
  ///
  /// In en, this message translates to:
  /// **'Transfers do not take a category.'**
  String get valTransferNoCategory;

  /// No description provided for @valTransferDestinationRequired.
  ///
  /// In en, this message translates to:
  /// **'Pick the account to transfer into.'**
  String get valTransferDestinationRequired;

  /// No description provided for @valTransferSameAccount.
  ///
  /// In en, this message translates to:
  /// **'A transfer needs two different accounts.'**
  String get valTransferSameAccount;

  /// No description provided for @valCrossCurrencyAmountRequired.
  ///
  /// In en, this message translates to:
  /// **'This transfer crosses currencies ({from} → {to}); enter the amount received in {to}.'**
  String valCrossCurrencyAmountRequired(String from, String to);

  /// No description provided for @valDestinationOnlyForTransfers.
  ///
  /// In en, this message translates to:
  /// **'Only transfers use a destination account.'**
  String get valDestinationOnlyForTransfers;

  /// No description provided for @valProjectNotFound.
  ///
  /// In en, this message translates to:
  /// **'Project not found.'**
  String get valProjectNotFound;

  /// No description provided for @valEntryNotFound.
  ///
  /// In en, this message translates to:
  /// **'Entry not found.'**
  String get valEntryNotFound;

  /// No description provided for @valBudgetAmountMustBePositive.
  ///
  /// In en, this message translates to:
  /// **'A budget needs an amount above zero.'**
  String get valBudgetAmountMustBePositive;

  /// No description provided for @valBudgetExpenseCategoriesOnly.
  ///
  /// In en, this message translates to:
  /// **'Budgets apply to expense categories only.'**
  String get valBudgetExpenseCategoriesOnly;

  /// No description provided for @valContributionNotFound.
  ///
  /// In en, this message translates to:
  /// **'Contribution not found.'**
  String get valContributionNotFound;

  /// No description provided for @valPlanNotFound.
  ///
  /// In en, this message translates to:
  /// **'Plan not found.'**
  String get valPlanNotFound;

  /// No description provided for @valRecurringNotDueYet.
  ///
  /// In en, this message translates to:
  /// **'This one isn\'t due yet.'**
  String get valRecurringNotDueYet;

  /// No description provided for @valRecurringDescriptionRequired.
  ///
  /// In en, this message translates to:
  /// **'Give the rule a description.'**
  String get valRecurringDescriptionRequired;

  /// No description provided for @valRecurringTransfersUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Recurring transfers are not supported yet.'**
  String get valRecurringTransfersUnsupported;

  /// No description provided for @valForeignPriceIncomplete.
  ///
  /// In en, this message translates to:
  /// **'A foreign price needs both an amount and a currency.'**
  String get valForeignPriceIncomplete;

  /// No description provided for @valForeignPriceRequiresManualConfirm.
  ///
  /// In en, this message translates to:
  /// **'Rules with a foreign price need manual confirmation, since the charge isn\'t known until the day it\'s billed.'**
  String get valForeignPriceRequiresManualConfirm;

  /// No description provided for @valForeignPriceSameCurrency.
  ///
  /// In en, this message translates to:
  /// **'The foreign price must be in a different currency than the account\'s ({currency}).'**
  String valForeignPriceSameCurrency(String currency);

  /// No description provided for @valRecurringRuleNotFound.
  ///
  /// In en, this message translates to:
  /// **'Recurring rule not found.'**
  String get valRecurringRuleNotFound;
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
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
