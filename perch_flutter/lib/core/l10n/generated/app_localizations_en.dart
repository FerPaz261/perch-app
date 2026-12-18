// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Perch';

  @override
  String get navHome => 'Home';

  @override
  String get navActivity => 'Activity';

  @override
  String get navBudgets => 'Budgets';

  @override
  String get navPlans => 'Plans';

  @override
  String get navStats => 'Stats';

  @override
  String get navAccounts => 'Accounts';

  @override
  String get navSettings => 'Settings';

  @override
  String get addTransaction => 'Add transaction';

  @override
  String get addShort => 'Add';

  @override
  String get menu => 'Menu';

  @override
  String get menuOnDevice => 'Your nest lives on this device';

  @override
  String get hideAmounts => 'Hide amounts';

  @override
  String get showAmounts => 'Show amounts';

  @override
  String get signInTitle => 'Welcome back';

  @override
  String get signInSubtitle =>
      'Log in to pick up your nest right where you left it.';

  @override
  String get backupSignInSubtitle =>
      'Log in or create an account, then Perch moves this device\'s data into it.';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Password';

  @override
  String get authShowPassword => 'Show password';

  @override
  String get authHidePassword => 'Hide password';

  @override
  String get authLogIn => 'Log in';

  @override
  String get authForgotPassword => 'Forgot password?';

  @override
  String get authNoAccount => 'New to Perch?';

  @override
  String get authCreateAccount => 'Create an account';

  @override
  String get createAccountTitle => 'Create an account';

  @override
  String get createAccountEmailIntro =>
      'Start with your email. Perch sends a code to check it\'s yours.';

  @override
  String get createAccountPasswordIntro =>
      'Last step: choose a password for your account.';

  @override
  String get createAccountFinish => 'Create account';

  @override
  String get resetPasswordTitle => 'Reset password';

  @override
  String get resetPasswordEmailIntro =>
      'Enter your email and Perch sends a code to reset your password.';

  @override
  String get resetPasswordNewIntro => 'Choose a new password.';

  @override
  String get resetPasswordFinish => 'Save password';

  @override
  String get authSendCode => 'Send code';

  @override
  String authCodeIntro(String email) {
    return 'Enter the code sent to $email. It works for a few minutes.';
  }

  @override
  String get authCode => 'Code';

  @override
  String get authCheckCode => 'Check code';

  @override
  String get authSendNewCode => 'Send a new code';

  @override
  String get authNewCodeSent => 'New code sent.';

  @override
  String get authNewPassword => 'New password';

  @override
  String get authPasswordRule =>
      'At least 8 characters, no spaces at the start or end.';

  @override
  String get authEmailInvalid =>
      'That doesn\'t look like an email. Check it and try again.';

  @override
  String get authPasswordMissing => 'Enter your password.';

  @override
  String get authPasswordTooWeak =>
      'Use at least 8 characters, with no spaces at the start or end.';

  @override
  String get authCodeMissing => 'Enter the code.';

  @override
  String get authWrongCredentials =>
      'Wrong email or password. Check them and try again.';

  @override
  String get authTooManyAttempts =>
      'Too many tries. Wait a few minutes and try again.';

  @override
  String get authCodeWrong => 'That code didn\'t work. Check it and try again.';

  @override
  String get createAccountCodeWrong =>
      'That code didn\'t work. Check it, or log in if you already have an account.';

  @override
  String get authCodeExpired =>
      'That code expired. Send a new one and try again.';

  @override
  String get authPasswordRejected =>
      'That password can\'t be used. Choose another and try again.';

  @override
  String get signOut => 'Sign out';

  @override
  String get signOutTitle => 'Sign out?';

  @override
  String get signOutMessage =>
      'Your nest is safely backed up — sign back in any time to pick up where you left off. Choose what happens to the copy on this device.';

  @override
  String get signOutKeepData => 'Keep data on this device';

  @override
  String get signOutClearData => 'Sign out & clear this device';

  @override
  String get signOutClearedDone => 'Signed out and this device was cleared.';

  @override
  String get accountGoneTitle => 'This account isn\'t available anymore';

  @override
  String get accountGoneMessage =>
      'The account signed in on this device was deleted or blocked. Your data is still here on this device — export a backup before it\'s cleared, or start fresh without it.';

  @override
  String get accountGoneExportFirst => 'Export a backup';

  @override
  String get accountGoneSkipExport => 'Clear without exporting';

  @override
  String get deleteConfirmWord => 'DELETE';

  @override
  String get deleteMyAccountAction => 'Delete my information from the server';

  @override
  String get deleteMyAccountTitle => 'Delete my account?';

  @override
  String get deleteMyAccountMessage =>
      'This permanently deletes your account and everything in it — every account, transaction, budget, and plan. There\'s no undo.';

  @override
  String deleteConfirmLabel(String word) {
    return 'Type $word to confirm';
  }

  @override
  String get deleteMyAccountExportFirst => 'Export a backup, then delete';

  @override
  String get deleteMyAccountSkipExport => 'Delete without exporting';

  @override
  String get deleteMyAccountDone => 'Your account has been deleted.';

  @override
  String get clearDeviceAction => 'Start over';

  @override
  String get clearDeviceTitle => 'Start over on this device?';

  @override
  String get clearDeviceMessage =>
      'This clears everything on this device — every account, transaction, budget, and plan. There\'s no undo, and nothing is backed up anywhere unless you export first.';

  @override
  String get clearDeviceExportFirst => 'Export a backup, then clear';

  @override
  String get clearDeviceSkipExport => 'Clear without exporting';

  @override
  String get clearDeviceDone => 'This device has been reset.';

  @override
  String get welcomeTitle => 'Welcome to Perch';

  @override
  String get welcomeSubtitle =>
      'Your money, at home on this device. No account needed, everything lives here until you decide to back it up.';

  @override
  String get welcomeStartOnDevice => 'Start on this device';

  @override
  String get welcomeSignIn => 'I have an account';

  @override
  String get backupSection => 'Back up & sync';

  @override
  String get backupGuestPitch =>
      'Perch works fully on this device. Create an account to keep a copy safe and use your nest on other devices.';

  @override
  String get backupStart => 'Back up this device';

  @override
  String get backupAdoptTitle => 'Move your data into this account?';

  @override
  String get backupAdoptMessage =>
      'Everything you\'ve tracked on this device will be uploaded to your account, and this device will stay in sync from now on.';

  @override
  String get backupAdoptConfirm => 'Move my data';

  @override
  String get backupSyncNow => 'Sync now';

  @override
  String get backupSynced => 'Backed up & syncing';

  @override
  String get backupNeverSynced => 'Not synced yet';

  @override
  String backupLastSynced(String when) {
    return 'Last synced $when';
  }

  @override
  String backupPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes waiting to sync',
      one: '1 change waiting to sync',
    );
    return '$_temp0';
  }

  @override
  String get backupUpToDate => 'Everything is backed up';

  @override
  String get syncSignedOutKeepCopy =>
      'Signed out. Your data stays on this device.';

  @override
  String get dataSection => 'Export & import';

  @override
  String get exportData => 'Export to JSON';

  @override
  String get exportDataHint => 'Save a copy of everything in one file.';

  @override
  String get importData => 'Import from JSON';

  @override
  String get importDataHint =>
      'Adds everything in a Perch export as new entries, never touches what you have.';

  @override
  String get importConfirmTitle => 'Import this file?';

  @override
  String get importConfirmMessage =>
      'Everything in the file is added to your nest as new entries, nothing you already have is changed or deleted. Importing the same file twice adds it twice.';

  @override
  String get importAction => 'Import';

  @override
  String get exportDone => 'Export saved.';

  @override
  String get importInvalidFile =>
      'That file doesn\'t look like a Perch export.';

  @override
  String importSummaryAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entries added.',
      one: '1 entry added.',
    );
    return '$_temp0';
  }

  @override
  String importSummaryWithSkipped(int imported, int skipped) {
    String _temp0 = intl.Intl.pluralLogic(
      imported,
      locale: localeName,
      other: '$imported entries added',
      one: '1 entry added',
    );
    String _temp1 = intl.Intl.pluralLogic(
      skipped,
      locale: localeName,
      other: '$skipped couldn\'t come along',
      one: '1 couldn\'t come along',
    );
    return '$_temp0; $_temp1.';
  }

  @override
  String get goodMorning => 'Good morning';

  @override
  String get goodAfternoon => 'Good afternoon';

  @override
  String get goodEvening => 'Good evening';

  @override
  String get bootstrapErrorTitle => 'We couldn\'t load your settings';

  @override
  String get onboardingNameTitle => 'What should we call you?';

  @override
  String get onboardingNameSubtitle =>
      'We\'ll use this to greet you around Perch.';

  @override
  String get onboardingNameHint => 'Your name';

  @override
  String get onboardingNameRequired => 'Tell us what to call you first.';

  @override
  String get onboardingCurrencyTitle => 'Which currency is home base?';

  @override
  String get onboardingCurrencySubtitle =>
      'Totals across every account convert into this currency. You can add and edit the USD rate later in Settings.';

  @override
  String get onboardingCurrencyHnl => 'HNL (Lempira)';

  @override
  String get onboardingCurrencyHnlHint => 'Recommended';

  @override
  String get onboardingCurrencyUsd => 'USD (Dollar)';

  @override
  String get onboardingBack => 'Back';

  @override
  String get onboardingContinue => 'Continue';

  @override
  String get onboardingStart => 'Start my nest';

  @override
  String get onboardingImportInstead => 'Have a backup? Import it instead';

  @override
  String get onboardingImportIncomplete =>
      'Imported, but that file didn\'t include your profile — finish setting up below.';

  @override
  String get errorNetwork =>
      'Couldn\'t reach the server. Check your connection and try again.';

  @override
  String get errorServer =>
      'Something went wrong on our side. Please try again.';

  @override
  String get errorAuth => 'Your session expired. Please sign in again.';

  @override
  String get errorUnexpected => 'Something unexpected happened. Try again.';

  @override
  String get loading => 'Loading';

  @override
  String ofTotal(String total) {
    return 'of $total';
  }

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get retry => 'Try again';

  @override
  String get done => 'Done';

  @override
  String get edit => 'Edit';

  @override
  String get today => 'Today';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get typeExpense => 'Expense';

  @override
  String get typeIncome => 'Income';

  @override
  String get typeTransfer => 'Transfer';

  @override
  String get activityIncome => 'Income';

  @override
  String get activityExpenses => 'Expenses';

  @override
  String get activityNet => 'Net';

  @override
  String get previousMonth => 'Previous month';

  @override
  String get nextMonth => 'Next month';

  @override
  String get backToThisMonth => 'Back to this month';

  @override
  String get searchNotes => 'Search notes';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get filterAllAccounts => 'All accounts';

  @override
  String get filterAllCategories => 'All categories';

  @override
  String get filterAllTypes => 'All types';

  @override
  String get clearFilters => 'Clear filters';

  @override
  String get activityEmptyTitle => 'A fresh month';

  @override
  String get activityEmptyMessage =>
      'Nothing recorded yet. Add your first entry and Perch will keep the running story.';

  @override
  String get activityFilteredEmptyTitle => 'No matches this month';

  @override
  String get activityFilteredEmptyMessage =>
      'Nothing fits those filters, try clearing one or two.';

  @override
  String get newEntryTitle => 'New entry';

  @override
  String get editEntryTitle => 'Edit entry';

  @override
  String get amountLabel => 'Amount';

  @override
  String get amountHint => '0.00';

  @override
  String get amountInvalid => 'Enter an amount greater than zero.';

  @override
  String get accountLabel => 'Account';

  @override
  String get fromAccountLabel => 'From';

  @override
  String get toAccountLabel => 'To';

  @override
  String receivedInLabel(String currency) {
    return 'Received in $currency';
  }

  @override
  String get receivedInvalid => 'Enter the amount that arrived.';

  @override
  String conversionRateNote(String from, String to) {
    return 'Different currencies, tell Perch how much $to arrived for the $from you sent.';
  }

  @override
  String get categoryLabel => 'Category';

  @override
  String get dateLabel => 'Date';

  @override
  String get pickDate => 'Pick a date';

  @override
  String get noteLabel => 'Note';

  @override
  String get noteHint => 'Add a note (optional)';

  @override
  String get saveEntry => 'Save entry';

  @override
  String get entrySaved => 'Entry saved.';

  @override
  String get entryDeleted => 'Entry deleted.';

  @override
  String get deleteEntryTitle => 'Delete this entry?';

  @override
  String get deleteEntryAction => 'Delete entry';

  @override
  String get deleteEntryMessage =>
      'It will leave your balances and totals. This can\'t be undone.';

  @override
  String get needAccountTitle => 'Add an account first';

  @override
  String get needAccountMessage =>
      'Entries live in an account. Create your first one to start recording.';

  @override
  String get transferNeedsTwoAccounts =>
      'Transfers move money between two accounts, add another account first.';

  @override
  String get homeNetWorth => 'Everything you have';

  @override
  String get homeNetThisMonth => 'this month';

  @override
  String get homeBudgetsLeft => 'Budgets left';

  @override
  String get homeThisMonth => 'This month';

  @override
  String get homeAccounts => 'Accounts';

  @override
  String get homeRecent => 'Recent entries';

  @override
  String get seeAll => 'See all';

  @override
  String get homeNoRecent =>
      'Your latest entries will perch here once you add a few.';

  @override
  String get accountsTitle => 'Accounts';

  @override
  String get acrossAllAccounts => 'Across all accounts';

  @override
  String get addAccount => 'Add account';

  @override
  String get accountsPickTitle => 'Pick an account';

  @override
  String get accountsPickMessage => 'Its balance and entries show up here.';

  @override
  String get newAccountTitle => 'New account';

  @override
  String get editAccountTitle => 'Edit account';

  @override
  String get accountNameLabel => 'Name';

  @override
  String get accountNameHint => 'e.g. BAC checking';

  @override
  String get accountNameRequired => 'Give the account a name.';

  @override
  String get accountTypeLabel => 'Type';

  @override
  String get accountTypeChecking => 'Checking';

  @override
  String get accountTypeSavings => 'Savings';

  @override
  String get accountTypeCash => 'Cash';

  @override
  String get accountTypeCard => 'Card';

  @override
  String get accountCurrencyLabel => 'Currency';

  @override
  String get accountCurrencyLocked =>
      'The currency is set when an account is created.';

  @override
  String get openingBalanceLabel => 'Opening balance';

  @override
  String get openingDateLabel => 'As of';

  @override
  String get openingBalanceHelp =>
      'The balance this account starts from, no history needed.';

  @override
  String get openingBalanceInvalid => 'Enter the starting balance.';

  @override
  String get accountIconLabel => 'Icon';

  @override
  String get accountColorLabel => 'Color';

  @override
  String get archivedLabel => 'Archived';

  @override
  String get archiveHelp =>
      'Archived accounts keep their history and stay in your net worth, but step out of the way.';

  @override
  String get archivedSection => 'Archived';

  @override
  String get accountSaved => 'Account saved.';

  @override
  String get accountDeleted => 'Account deleted.';

  @override
  String get deleteAccountTitle => 'Delete this account?';

  @override
  String get deleteAccountAction => 'Delete account';

  @override
  String get saveAccount => 'Save account';

  @override
  String get deleteAccountMessage =>
      'Its entries go with it; transfers other accounts received stay put. If you might come back to it, archive it instead.';

  @override
  String get accountsEmptyTitle => 'Your nest starts here';

  @override
  String get accountsEmptyMessage =>
      'Add each place your money lives, bank, savings, cash, with the balance it holds today.';

  @override
  String startedAt(String amount, String date) {
    return 'Started at $amount on $date';
  }

  @override
  String get budgetsTitle => 'Budgets';

  @override
  String get budgetsLeftToSpend => 'Left to spend';

  @override
  String budgetsLeftToSpendIn(String month) {
    return 'Left to spend in $month';
  }

  @override
  String daysToGo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days to go',
      one: 'last day of the month',
    );
    return '$_temp0';
  }

  @override
  String get saveBudget => 'Save budget';

  @override
  String budgetLeft(String amount) {
    return '$amount left';
  }

  @override
  String budgetOver(String amount) {
    return '$amount over';
  }

  @override
  String budgetSpentOf(String spent, String budget) {
    return '$spent of $budget';
  }

  @override
  String get budgetsNotBudgeted => 'Not budgeted yet';

  @override
  String get budgetsEmptyTitle => 'Give your months a shape';

  @override
  String get budgetsEmptyMessage =>
      'Set a monthly amount for a category and Perch will show how much room is left, no scolding, just the number.';

  @override
  String get setBudget => 'Set budget';

  @override
  String get editBudget => 'Edit budget';

  @override
  String get budgetAmountLabel => 'Monthly amount';

  @override
  String get budgetAmountInvalid => 'Enter an amount above zero.';

  @override
  String get removeBudget => 'Remove budget';

  @override
  String get budgetSaved => 'Budget saved.';

  @override
  String get budgetRemoved => 'Budget removed.';

  @override
  String spentThisMonth(String amount) {
    return '$amount spent this month';
  }

  @override
  String get plansTitle => 'Plans';

  @override
  String get plansEmptyTitle => 'Dream a little';

  @override
  String get plansEmptyMessage =>
      'Create a plan: a trip, a laptop, a rainy-day fund, and watch it fill up bit by bit.';

  @override
  String get addPlan => 'New plan';

  @override
  String get newPlanTitle => 'New plan';

  @override
  String get editPlanTitle => 'Edit plan';

  @override
  String get planNameLabel => 'Name';

  @override
  String get planNameHint => 'e.g. December trip';

  @override
  String get planNameRequired => 'Give the plan a name.';

  @override
  String get planTargetLabel => 'Target amount';

  @override
  String get planTargetInvalid => 'Set a target above zero.';

  @override
  String get planTargetDateLabel => 'Target date (optional)';

  @override
  String get planClearTargetDate => 'No target date';

  @override
  String get planIconLabel => 'Icon';

  @override
  String get planNoteLabel => 'Note';

  @override
  String get planArchiveHelp =>
      'Archived plans keep their history but step out of the main list.';

  @override
  String get planSaved => 'Plan saved.';

  @override
  String get planDeleted => 'Plan deleted.';

  @override
  String get deletePlanTitle => 'Delete this plan?';

  @override
  String get deletePlanAction => 'Delete plan';

  @override
  String get savePlan => 'Save plan';

  @override
  String get deletePlanMessage =>
      'Its contribution history goes with it. If it might come back, archive it instead.';

  @override
  String savedOfTarget(String saved, String target) {
    return '$saved of $target';
  }

  @override
  String get planReached => 'Reached. Nicely done.';

  @override
  String get plansSavedSoFar => 'Saved across your plans';

  @override
  String get plansPickTitle => 'Pick a plan';

  @override
  String get plansPickMessage => 'Its progress and history show up here.';

  @override
  String planToGo(String amount) {
    return '$amount to go';
  }

  @override
  String planMonthlyPace(String amount, String month) {
    return '$amount a month reaches $month';
  }

  @override
  String get addContribution => 'Add money';

  @override
  String get contributionSaved => 'Added to the plan.';

  @override
  String get contributionDeleted => 'Contribution removed.';

  @override
  String get deleteContributionTitle => 'Remove this contribution?';

  @override
  String get deleteContributionAction => 'Remove contribution';

  @override
  String get deleteContributionMessage => 'It will leave the plan\'s progress.';

  @override
  String get contributionsHeader => 'History';

  @override
  String get noContributions => 'Nothing here yet, add the first bit.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get profileSection => 'Profile';

  @override
  String get saveProfile => 'Save profile';

  @override
  String get saveRate => 'Save rate';

  @override
  String get dangerZone => 'Danger zone';

  @override
  String get currencyHnlLabel => 'L · HNL';

  @override
  String get currencyUsdLabel => '\$ · USD';

  @override
  String get displayNameLabel => 'Name';

  @override
  String get baseCurrencyLabel => 'Base currency';

  @override
  String get baseCurrencyHelp =>
      'Totals everywhere convert into this currency.';

  @override
  String get settingsSaved => 'Settings saved.';

  @override
  String get exchangeRateSection => 'Exchange rate';

  @override
  String ratePerUnit(String base, String quote) {
    return '$base per 1 $quote';
  }

  @override
  String get exchangeRateHelp =>
      'Used to convert between your currencies, set it to the rate you actually get.';

  @override
  String get rateSaved => 'Rate saved.';

  @override
  String get rateInvalid => 'Enter a rate above zero.';

  @override
  String get recurringSection => 'Recurring';

  @override
  String get recurringManage => 'Recurring entries';

  @override
  String get recurringManageHint => 'Salary, rent, subscriptions';

  @override
  String get recurringTitle => 'Recurring entries';

  @override
  String get recurringEmptyTitle => 'Set it and forget it';

  @override
  String get recurringEmptyMessage =>
      'Salary, rent, subscriptions, Perch can post them for you, or remind you when they\'re due.';

  @override
  String get addRule => 'New recurring entry';

  @override
  String get newRuleTitle => 'New recurring entry';

  @override
  String get editRuleTitle => 'Edit recurring entry';

  @override
  String get ruleDescriptionLabel => 'Description';

  @override
  String get ruleDescriptionHint => 'e.g. Rent';

  @override
  String get ruleDescriptionRequired => 'Give it a description.';

  @override
  String get frequencyLabel => 'Repeats';

  @override
  String get frequencyWeekly => 'Weekly';

  @override
  String get frequencyBiweekly => 'Every 2 weeks';

  @override
  String get frequencyMonthly => 'Monthly';

  @override
  String get frequencyYearly => 'Yearly';

  @override
  String get nextDueLabel => 'Next due';

  @override
  String get endDateLabel => 'Ends (optional)';

  @override
  String get noEndDate => 'No end date';

  @override
  String foreignPriceLabel(String currency) {
    return 'Priced in $currency';
  }

  @override
  String foreignPriceHelp(String currency) {
    return 'For subscriptions billed in $currency, like Netflix. Perch reminds you when it\'s due and you confirm the exact amount charged that day, since the rate moves.';
  }

  @override
  String foreignAmountLabel(String currency) {
    return '$currency price';
  }

  @override
  String get autoPostLabel => 'Post automatically';

  @override
  String get autoPostHelp => 'Off means Perch asks you to confirm on the day.';

  @override
  String get autoPostForeignPriceHelp =>
      'Not available here — the exact amount is confirmed by hand each time, since it\'s priced in another currency.';

  @override
  String get activeLabel => 'Active';

  @override
  String get activeHelp => 'Paused rules keep their place but stop posting.';

  @override
  String get ruleSaved => 'Rule saved.';

  @override
  String get ruleDeleted => 'Rule deleted.';

  @override
  String get deleteRuleTitle => 'Delete this rule?';

  @override
  String get deleteRuleAction => 'Delete rule';

  @override
  String get saveRule => 'Save rule';

  @override
  String get deleteRuleMessage =>
      'Entries it already posted stay in your history.';

  @override
  String get pausedLabel => 'Paused';

  @override
  String nextDueOn(String date) {
    return 'next $date';
  }

  @override
  String get statsInVsOut => 'Six months of in and out';

  @override
  String statsYouSpent(String amount) {
    return 'You spent $amount';
  }

  @override
  String statsLessThan(String amount, String month) {
    return '$amount less than $month. Nice.';
  }

  @override
  String statsMoreThan(String amount, String month) {
    return '$amount more than $month.';
  }

  @override
  String statsSameAs(String month) {
    return 'About the same as $month.';
  }

  @override
  String get statsWhereItWent => 'Where it went';

  @override
  String get statsOther => 'Other';

  @override
  String get statsNoSpending => 'No spending recorded this month.';

  @override
  String get statsEmptyTitle => 'Numbers need a little food';

  @override
  String get statsEmptyMessage =>
      'Add some entries and the pictures will draw themselves.';

  @override
  String get dueSection => 'Ready to confirm';

  @override
  String get confirmAction => 'Confirm';

  @override
  String get skipAction => 'Skip';

  @override
  String get confirmedMessage => 'Posted to your ledger.';

  @override
  String get foreignConfirmTitle => 'What\'s the damage?';

  @override
  String get foreignPriceReferenceTag => 'reference';

  @override
  String foreignConfirmMessage(String reference) {
    return 'Reference price: $reference. Type in what was actually charged.';
  }

  @override
  String get foreignConfirmEstimateNote =>
      'Estimated from today\'s exchange rate — adjust to match your bank.';

  @override
  String get foreignConfirmRateMissing =>
      'No exchange rate set, so this starts empty — add one in Settings for an estimate next time.';

  @override
  String get skippedMessage => 'Skipped this one.';

  @override
  String get webNoticeTitle => 'Perch lives on your device';

  @override
  String get webNoticeBodyPrimary =>
      'Perch keeps your money notes in a private nest right on your phone or computer, nothing sits in a browser tab. That\'s by design: your data works offline and stays yours.';

  @override
  String get webNoticeBodySecondary =>
      'To start perching, open the app on your phone or desktop.';

  @override
  String get spokenPlus => 'plus';

  @override
  String get spokenMinus => 'minus';

  @override
  String get spokenHidden => 'amount hidden';

  @override
  String get spokenCurrencyHnl => 'lempiras';

  @override
  String get spokenCurrencyUsd => 'dollars';

  @override
  String get themeModeTooltip => 'Appearance';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get languageSection => 'Language';

  @override
  String get languageTooltip => 'Language';

  @override
  String get languageSystem => 'System';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageSpanish => 'Español';

  @override
  String get categoriesSection => 'Categories';

  @override
  String get categoriesManage => 'Your categories';

  @override
  String get categoriesManageHint =>
      'Add, rename, reorder or tidy up what entries file under.';

  @override
  String get categoriesTitle => 'Categories';

  @override
  String get expenseCategories => 'Expense';

  @override
  String get incomeCategories => 'Income';

  @override
  String get archivedCategories => 'Archived';

  @override
  String get showArchived => 'Show';

  @override
  String get hideArchived => 'Hide';

  @override
  String get addCategory => 'Add category';

  @override
  String get newCategoryChip => 'New category';

  @override
  String get newCategoryTitle => 'New category';

  @override
  String get editCategoryTitle => 'Edit category';

  @override
  String get categoryNameLabel => 'Name';

  @override
  String get categoryNameRequired => 'Give the category a name.';

  @override
  String get categoryKindLabel => 'Kind';

  @override
  String get categoryKindExpense => 'Expense';

  @override
  String get categoryKindIncome => 'Income';

  @override
  String get categoryIconLabel => 'Icon';

  @override
  String categoryIconOption(int n, int of) {
    return 'Icon $n of $of';
  }

  @override
  String get saveCategory => 'Save category';

  @override
  String get reorderHandle => 'Drag to reorder';

  @override
  String get noCategoriesOfKind => 'None yet.';

  @override
  String get categoryArchivedMeta => 'Archived';

  @override
  String categoryUsageEntries(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entries',
      one: '1 entry',
    );
    return '$_temp0';
  }

  @override
  String categoryUsageRules(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count recurring rules',
      one: '1 recurring rule',
    );
    return '$_temp0';
  }

  @override
  String categoryUsageAnd(String entries, String rules) {
    return '$entries and $rules';
  }

  @override
  String get archiveCategoryAction => 'Archive category';

  @override
  String get unarchiveCategoryAction => 'Unarchive category';

  @override
  String get deleteCategoryAction => 'Delete category';

  @override
  String get mergeCategoryAction => 'Merge into another';

  @override
  String get mergeCategoriesConfirm => 'Merge categories';

  @override
  String archiveCategoryTitle(String name) {
    return 'Archive $name?';
  }

  @override
  String get archiveCategoryMessage =>
      'It leaves your pickers. Past entries keep the label, and you can unarchive it any time.';

  @override
  String deleteCategoryTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get deleteCategoryMessage =>
      'Nothing uses it yet. This can\'t be undone.';

  @override
  String get categoryBudgetEnds => ' Its budget ends too.';

  @override
  String mergePickTitle(String name) {
    return 'Merge $name into…';
  }

  @override
  String get mergeNoTargets =>
      'There is no other category of this kind to merge into.';

  @override
  String mergeConfirmTitle(String from, String into) {
    return 'Merge $from into $into?';
  }

  @override
  String mergeConfirmEverything(String from, String into, String budget) {
    return 'Everything will move to $into, then $from is deleted.$budget This can\'t be undone.';
  }

  @override
  String mergeConfirmSingle(
    String what,
    String from,
    String into,
    String budget,
  ) {
    return '$what will move to $into, then $from is deleted.$budget This can\'t be undone.';
  }

  @override
  String mergeConfirmMultiple(
    String what,
    String from,
    String into,
    String budget,
  ) {
    return '$what will move to $into, then $from is deleted.$budget This can\'t be undone.';
  }

  @override
  String mergeBudgetMoves(String from, String into) {
    return ' $from\'s budget moves over too, unless $into already has one.';
  }

  @override
  String get categorySaved => 'Category saved.';

  @override
  String get categoryArchived => 'Category archived.';

  @override
  String get categoryDeleted => 'Category deleted.';

  @override
  String categoryMerged(String into) {
    return 'Merged into $into.';
  }

  @override
  String get categoriesReorderFailed =>
      'Perch couldn\'t save that order. Try again.';

  @override
  String get valOnboardingRequired => 'Run onboarding before using accounts.';

  @override
  String get valSettingsNotFound => 'Settings not found; complete setup first.';

  @override
  String valMissingExchangeRate(String currency) {
    return 'No exchange rate set for $currency. Add one in Settings first.';
  }

  @override
  String valUnsupportedCurrency(String code) {
    return 'Unsupported currency \"$code\".';
  }

  @override
  String get valDisplayNameRequired => 'Display name must not be empty.';

  @override
  String get valRateMustBePositive => 'The rate must be greater than zero.';

  @override
  String get valAccountNotFound => 'Account not found.';

  @override
  String get valCategoryNotFound => 'Category not found.';

  @override
  String get valCategoryInUse =>
      'This category has entries or recurring rules. Archive or merge it instead.';

  @override
  String get valCategoryMergeIntoSelf =>
      'Pick a different category to merge into.';

  @override
  String get valCategoryMergeAcrossKinds =>
      'Categories merge only with others of the same kind.';

  @override
  String valCategoryDuplicate(String name) {
    return 'You already have a category called $name.';
  }

  @override
  String valCategoryNotIncome(String name) {
    return '\"$name\" is not an income category.';
  }

  @override
  String valCategoryNotExpense(String name) {
    return '\"$name\" is not an expense category.';
  }

  @override
  String get valInvalidMonth => 'Month must be between 1 and 12.';

  @override
  String get valAmountMustBePositive => 'Amount must be greater than zero.';

  @override
  String get valTransferNoCategory => 'Transfers do not take a category.';

  @override
  String get valTransferDestinationRequired =>
      'Pick the account to transfer into.';

  @override
  String get valTransferSameAccount =>
      'A transfer needs two different accounts.';

  @override
  String valCrossCurrencyAmountRequired(String from, String to) {
    return 'This transfer crosses currencies ($from → $to); enter the amount received in $to.';
  }

  @override
  String get valDestinationOnlyForTransfers =>
      'Only transfers use a destination account.';

  @override
  String get valProjectNotFound => 'Project not found.';

  @override
  String get valEntryNotFound => 'Entry not found.';

  @override
  String get valBudgetAmountMustBePositive =>
      'A budget needs an amount above zero.';

  @override
  String get valBudgetExpenseCategoriesOnly =>
      'Budgets apply to expense categories only.';

  @override
  String get valContributionNotFound => 'Contribution not found.';

  @override
  String get valPlanNotFound => 'Plan not found.';

  @override
  String get valRecurringNotDueYet => 'This one isn\'t due yet.';

  @override
  String get valRecurringDescriptionRequired => 'Give the rule a description.';

  @override
  String get valRecurringTransfersUnsupported =>
      'Recurring transfers are not supported yet.';

  @override
  String get valForeignPriceIncomplete =>
      'A foreign price needs both an amount and a currency.';

  @override
  String get valForeignPriceRequiresManualConfirm =>
      'Rules with a foreign price need manual confirmation, since the charge isn\'t known until the day it\'s billed.';

  @override
  String valForeignPriceSameCurrency(String currency) {
    return 'The foreign price must be in a different currency than the account\'s ($currency).';
  }

  @override
  String get valRecurringRuleNotFound => 'Recurring rule not found.';
}
