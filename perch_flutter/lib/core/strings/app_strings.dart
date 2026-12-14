/// Central user-facing strings for Perch.
abstract final class AppStrings {
  static const appName = 'Perch';

  // Navigation
  static const navHome = 'Home';
  static const navActivity = 'Activity';
  static const navBudgets = 'Budgets';
  static const navPlans = 'Plans';
  static const navStats = 'Stats';
  static const navAccounts = 'Accounts';
  static const navSettings = 'Settings';
  static const addTransaction = 'Add transaction';
  static const addShort = 'Add';
  static const menu = 'Menu';
  static const menuOnDevice = 'Your nest lives on this device';
  static const hideAmounts = 'Hide amounts';
  static const showAmounts = 'Show amounts';

  // Sign in
  static const signInTitle = 'Welcome back';
  static const signInSubtitle =
      'Log in to pick up your nest right where you left it.';
  static const backupSignInSubtitle =
      'Log in or create an account, then Perch moves this device\'s data '
      'into it.';
  static const authEmail = 'Email';
  static const authPassword = 'Password';
  static const authShowPassword = 'Show password';
  static const authHidePassword = 'Hide password';
  static const authLogIn = 'Log in';
  static const authForgotPassword = 'Forgot password?';
  static const authNoAccount = 'New to Perch?';
  static const authCreateAccount = 'Create an account';

  // Email code flows (create account, reset password)
  static const createAccountTitle = 'Create an account';
  static const createAccountEmailIntro =
      "Start with your email. Perch sends a code to check it's yours.";
  static const createAccountPasswordIntro =
      'Last step: choose a password for your account.';
  static const createAccountFinish = 'Create account';
  static const resetPasswordTitle = 'Reset password';
  static const resetPasswordEmailIntro =
      'Enter your email and Perch sends a code to reset your password.';
  static const resetPasswordNewIntro = 'Choose a new password.';
  static const resetPasswordFinish = 'Save password';
  static const authSendCode = 'Send code';
  static String authCodeIntro(String email) =>
      'Enter the code sent to $email. It works for a few minutes.';
  static const authCode = 'Code';
  static const authCheckCode = 'Check code';
  static const authSendNewCode = 'Send a new code';
  static const authNewCodeSent = 'New code sent.';
  static const authNewPassword = 'New password';
  static const authPasswordRule =
      'At least 8 characters, no spaces at the start or end.';

  // Sign-in errors (inline, never scolding)
  static const authEmailInvalid =
      "That doesn't look like an email. Check it and try again.";
  static const authPasswordMissing = 'Enter your password.';
  static const authPasswordTooWeak =
      'Use at least 8 characters, with no spaces at the start or end.';
  static const authCodeMissing = 'Enter the code.';
  static const authWrongCredentials =
      'Wrong email or password. Check them and try again.';
  static const authTooManyAttempts =
      'Too many tries. Wait a few minutes and try again.';
  static const authCodeWrong = "That code didn't work. Check it and try again.";
  static const createAccountCodeWrong =
      "That code didn't work. Check it, or log in if you already have an "
      'account.';
  static const authCodeExpired =
      'That code expired. Send a new one and try again.';
  static const authPasswordRejected =
      "That password can't be used. Choose another and try again.";

  // Auth
  static const signOut = 'Sign out';
  static const signOutTitle = 'Sign out?';
  static const signOutMessage =
      "Your nest is safely backed up — sign back in any time to pick up "
      'where you left off. Choose what happens to the copy on this device.';
  static const signOutKeepData = 'Keep data on this device';
  static const signOutClearData = 'Sign out & clear this device';
  static const signOutClearedDone = 'Signed out and this device was cleared.';

  // Account gone (deleted or blocked elsewhere)
  static const accountGoneTitle = "This account isn't available anymore";
  static const accountGoneMessage =
      'The account signed in on this device was deleted or blocked. Your '
      "data is still here on this device — export a backup before it's "
      'cleared, or start fresh without it.';
  static const accountGoneExportFirst = 'Export a backup';
  static const accountGoneSkipExport = 'Clear without exporting';

  // Delete my account (the whole Perch account, not a bank account)
  static const deleteMyAccountAction = 'Delete my information from the server';
  static const deleteMyAccountTitle = 'Delete my account?';
  static const deleteMyAccountMessage =
      "This permanently deletes your account and everything in it — every "
      "account, transaction, budget, and plan. There's no undo.";
  static const deleteMyAccountConfirmLabel = 'Type DELETE to confirm';
  static const deleteMyAccountExportFirst = 'Export a backup, then delete';
  static const deleteMyAccountSkipExport = 'Delete without exporting';
  static const deleteMyAccountDone = 'Your account has been deleted.';

  // Start over (guest mode's equivalent of sign-out — there's no account to
  // sign out of, so this clears the device instead)
  static const clearDeviceAction = 'Start over';
  static const clearDeviceTitle = 'Start over on this device?';
  static const clearDeviceMessage =
      "This clears everything on this device — every account, transaction, "
      "budget, and plan. There's no undo, and nothing is backed up "
      'anywhere unless you export first.';
  static const clearDeviceConfirmLabel = 'Type DELETE to confirm';
  static const clearDeviceExportFirst = 'Export a backup, then clear';
  static const clearDeviceSkipExport = 'Clear without exporting';
  static const clearDeviceDone = 'This device has been reset.';

  // Welcome gate (first run)
  static const welcomeTitle = 'Welcome to Perch';
  static const welcomeSubtitle =
      'Your money, at home on this device. No account needed, everything '
      'lives here until you decide to back it up.';
  static const welcomeStartOnDevice = 'Start on this device';
  static const welcomeSignIn = 'I have an account';

  // Back up & sync
  static const backupSection = 'Back up & sync';
  static const backupGuestPitch =
      'Perch works fully on this device. Create an account to keep a copy '
      'safe and use your nest on other devices.';
  static const backupStart = 'Back up this device';
  static const backupAdoptTitle = 'Move your data into this account?';
  static const backupAdoptMessage =
      "Everything you've tracked on this device will be uploaded to your "
      'account, and this device will stay in sync from now on.';
  static const backupAdoptConfirm = 'Move my data';
  static const backupSyncNow = 'Sync now';
  static const backupSynced = 'Backed up & syncing';
  static const backupNeverSynced = 'Not synced yet';
  static String backupLastSynced(String when) => 'Last synced $when';
  static String backupPending(int count) => count == 1
      ? '1 change waiting to sync'
      : '$count changes waiting to sync';
  static const backupUpToDate = 'Everything is backed up';
  static const syncSignedOutKeepCopy =
      'Signed out. Your data stays on this device.';

  // Export & import
  static const dataSection = 'Export & import';
  static const exportData = 'Export to JSON';
  static const exportDataHint = 'Save a copy of everything in one file.';
  static const importData = 'Import from JSON';
  static const importDataHint =
      'Adds everything in a Perch export as new entries, never touches '
      'what you have.';
  static const importConfirmTitle = 'Import this file?';
  static const importConfirmMessage =
      'Everything in the file is added to your nest as new entries, '
      'nothing you already have is changed or deleted. Importing the same '
      'file twice adds it twice.';
  static const importAction = 'Import';
  static const exportDone = 'Export saved.';
  static const importInvalidFile =
      "That file doesn't look like a Perch export.";
  static String importSummary(int imported, int skipped) {
    final added = imported == 1 ? '1 entry added' : '$imported entries added';
    if (skipped == 0) return '$added.';
    final left = skipped == 1
        ? "1 couldn't come along"
        : "$skipped couldn't come along";
    return '$added; $left.';
  }

  // Greetings
  static const goodMorning = 'Good morning';
  static const goodAfternoon = 'Good afternoon';
  static const goodEvening = 'Good evening';

  // Bootstrap gate
  static const bootstrapErrorTitle = "We couldn't load your settings";

  // Onboarding
  static const onboardingNameTitle = "What should we call you?";
  static const onboardingNameSubtitle =
      "We'll use this to greet you around Perch.";
  static const onboardingNameHint = 'Your name';
  static const onboardingNameRequired = 'Tell us what to call you first.';
  static const onboardingCurrencyTitle = 'Which currency is home base?';
  static const onboardingCurrencySubtitle =
      'Totals across every account convert into this currency. You can add '
      'and edit the USD rate later in Settings.';
  static const onboardingCurrencyHnl = 'HNL (Lempira)';
  static const onboardingCurrencyHnlHint = 'Recommended';
  static const onboardingCurrencyUsd = 'USD (Dollar)';
  static const onboardingBack = 'Back';
  static const onboardingContinue = 'Continue';
  static const onboardingStart = 'Start my nest';
  static const onboardingImportInstead = 'Have a backup? Import it instead';
  static const onboardingImportIncomplete =
      "Imported, but that file didn't include your profile — finish "
      'setting up below.';

  // Errors
  static const errorNetwork =
      "Couldn't reach the server. Check your connection and try again.";
  static const errorServer =
      'Something went wrong on our side. Please try again.';
  static const errorAuth = 'Your session expired. Please sign in again.';
  static const errorUnexpected = 'Something unexpected happened. Try again.';

  // Common actions
  static const loading = 'Loading';
  static String ofTotal(String total) => 'of $total';
  static const save = 'Save';
  static const cancel = 'Cancel';
  static const delete = 'Delete';
  static const retry = 'Try again';
  static const done = 'Done';
  static const edit = 'Edit';

  // Dates
  static const monthNames = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
  static const shortMonthNames = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  static const weekdayNames = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];
  static const today = 'Today';
  static const yesterday = 'Yesterday';

  // Transaction types
  static const typeExpense = 'Expense';
  static const typeIncome = 'Income';
  static const typeTransfer = 'Transfer';

  // Activity
  static const activityIncome = 'Income';
  static const activityExpenses = 'Expenses';
  static const activityNet = 'Net';
  static const previousMonth = 'Previous month';
  static const nextMonth = 'Next month';
  static const backToThisMonth = 'Back to this month';
  static const searchNotes = 'Search notes';
  static const clearSearch = 'Clear search';
  static const filterAllAccounts = 'All accounts';
  static const filterAllCategories = 'All categories';
  static const filterAllTypes = 'All types';
  static const clearFilters = 'Clear filters';
  static const activityEmptyTitle = 'A fresh month';
  static const activityEmptyMessage =
      'Nothing recorded yet. Add your first entry and Perch will keep '
      'the running story.';
  static const activityFilteredEmptyTitle = 'No matches this month';
  static const activityFilteredEmptyMessage =
      'Nothing fits those filters, try clearing one or two.';

  // Transaction sheet
  static const newEntryTitle = 'New entry';
  static const editEntryTitle = 'Edit entry';
  static const amountLabel = 'Amount';
  static const amountHint = '0.00';
  static const amountInvalid = 'Enter an amount greater than zero.';
  static const accountLabel = 'Account';
  static const fromAccountLabel = 'From';
  static const toAccountLabel = 'To';
  static String receivedInLabel(String currency) => 'Received in $currency';
  static const receivedInvalid = 'Enter the amount that arrived.';
  static String conversionRateNote(String from, String to) =>
      'Different currencies, tell Perch how much $to arrived for the '
      '$from you sent.';
  static const categoryLabel = 'Category';
  static const dateLabel = 'Date';
  static const pickDate = 'Pick a date';
  static const noteLabel = 'Note';
  static const noteHint = 'Add a note (optional)';
  static const saveEntry = 'Save entry';
  static const entrySaved = 'Entry saved.';
  static const entryDeleted = 'Entry deleted.';
  static const deleteEntryTitle = 'Delete this entry?';
  static const deleteEntryAction = 'Delete entry';
  static const deleteEntryMessage =
      "It will leave your balances and totals. This can't be undone.";
  static const needAccountTitle = 'Add an account first';
  static const needAccountMessage =
      'Entries live in an account. Create your first one to start recording.';
  static const transferNeedsTwoAccounts =
      'Transfers move money between two accounts, add another account first.';

  // Home
  static const homeNetWorth = 'Everything you have';
  static const homeNetThisMonth = 'this month';
  static const homeBudgetsLeft = 'Budgets left';
  static const homeThisMonth = 'This month';
  static const homeAccounts = 'Accounts';
  static const homeRecent = 'Recent entries';
  static const seeAll = 'See all';
  static const homeNoRecent =
      'Your latest entries will perch here once you add a few.';

  // Accounts
  static const accountsTitle = 'Accounts';
  static const acrossAllAccounts = 'Across all accounts';
  static const addAccount = 'Add account';
  static const accountsPickTitle = 'Pick an account';
  static const accountsPickMessage = 'Its balance and entries show up here.';
  static const newAccountTitle = 'New account';
  static const editAccountTitle = 'Edit account';
  static const accountNameLabel = 'Name';
  static const accountNameHint = 'e.g. BAC checking';
  static const accountNameRequired = 'Give the account a name.';
  static const accountTypeLabel = 'Type';
  static const accountTypeChecking = 'Checking';
  static const accountTypeSavings = 'Savings';
  static const accountTypeCash = 'Cash';
  static const accountTypeCard = 'Card';
  static const accountCurrencyLabel = 'Currency';
  static const accountCurrencyLocked =
      'The currency is set when an account is created.';
  static const openingBalanceLabel = 'Opening balance';
  static const openingDateLabel = 'As of';
  static const openingBalanceHelp =
      'The balance this account starts from, no history needed.';
  static const openingBalanceInvalid = 'Enter the starting balance.';
  static const accountIconLabel = 'Icon';
  static const accountColorLabel = 'Color';
  static const archivedLabel = 'Archived';
  static const archiveHelp =
      'Archived accounts keep their history and stay in your net worth, '
      'but step out of the way.';
  static const archivedSection = 'Archived';
  static const accountSaved = 'Account saved.';
  static const accountDeleted = 'Account deleted.';
  static const deleteAccountTitle = 'Delete this account?';
  static const deleteAccountAction = 'Delete account';
  static const saveAccount = 'Save account';
  static const deleteAccountMessage =
      'Its entries go with it; transfers other accounts received stay put. '
      'If you might come back to it, archive it instead.';
  static const accountsEmptyTitle = 'Your nest starts here';
  static const accountsEmptyMessage =
      'Add each place your money lives, bank, savings, cash, with the '
      'balance it holds today.';
  static String startedAt(String amount, String date) =>
      'Started at $amount on $date';

  // Budgets
  static const budgetsTitle = 'Budgets';
  static const budgetsLeftToSpend = 'Left to spend';
  static String budgetsLeftToSpendIn(String month) => 'Left to spend in $month';
  static String daysToGo(int days) =>
      days == 1 ? 'last day of the month' : '$days days to go';
  static const saveBudget = 'Save budget';
  static String budgetLeft(String amount) => '$amount left';
  static String budgetOver(String amount) => '$amount over';
  static String budgetSpentOf(String spent, String budget) =>
      '$spent of $budget';
  static const budgetsNotBudgeted = 'Not budgeted yet';
  static const budgetsEmptyTitle = 'Give your months a shape';
  static const budgetsEmptyMessage =
      'Set a monthly amount for a category and Perch will show how much '
      'room is left, no scolding, just the number.';
  static const setBudget = 'Set budget';
  static const editBudget = 'Edit budget';
  static const budgetAmountLabel = 'Monthly amount';
  static const budgetAmountInvalid = 'Enter an amount above zero.';
  static const removeBudget = 'Remove budget';
  static const budgetSaved = 'Budget saved.';
  static const budgetRemoved = 'Budget removed.';
  static String spentThisMonth(String amount) => '$amount spent this month';

  // Plans
  static const plansTitle = 'Plans';
  static const plansEmptyTitle = 'Dream a little';
  static const plansEmptyMessage =
      'Create a plan: a trip, a laptop, a rainy-day fund, and watch it '
      'fill up bit by bit.';
  static const addPlan = 'New plan';
  static const newPlanTitle = 'New plan';
  static const editPlanTitle = 'Edit plan';
  static const planNameLabel = 'Name';
  static const planNameHint = 'e.g. December trip';
  static const planNameRequired = 'Give the plan a name.';
  static const planTargetLabel = 'Target amount';
  static const planTargetInvalid = 'Set a target above zero.';
  static const planTargetDateLabel = 'Target date (optional)';
  static const planClearTargetDate = 'No target date';
  static const planIconLabel = 'Icon';
  static const planNoteLabel = 'Note';
  static const planArchiveHelp =
      'Archived plans keep their history but step out of the main list.';
  static const planSaved = 'Plan saved.';
  static const planDeleted = 'Plan deleted.';
  static const deletePlanTitle = 'Delete this plan?';
  static const deletePlanAction = 'Delete plan';
  static const savePlan = 'Save plan';
  static const deletePlanMessage =
      'Its contribution history goes with it. If it might come back, '
      'archive it instead.';
  static String savedOfTarget(String saved, String target) =>
      '$saved of $target';
  static const planReached = 'Reached. Nicely done.';
  static const plansSavedSoFar = 'Saved across your plans';
  static const plansPickTitle = 'Pick a plan';
  static const plansPickMessage = 'Its progress and history show up here.';
  static String planToGo(String amount) => '$amount to go';
  static String planMonthlyPace(String amount, String month) =>
      '$amount a month reaches $month';
  static const addContribution = 'Add money';
  static const contributionSaved = 'Added to the plan.';
  static const contributionDeleted = 'Contribution removed.';
  static const deleteContributionTitle = 'Remove this contribution?';
  static const deleteContributionAction = 'Remove contribution';
  static const deleteContributionMessage = "It will leave the plan's progress.";
  static const contributionsHeader = 'History';
  static const noContributions = 'Nothing here yet, add the first bit.';

  // Settings
  static const settingsTitle = 'Settings';
  static const profileSection = 'Profile';
  static const saveProfile = 'Save profile';
  static const saveRate = 'Save rate';
  static const dangerZone = 'Danger zone';
  static const currencyHnlLabel = 'L · HNL';
  static const currencyUsdLabel = r'$ · USD';
  static const displayNameLabel = 'Name';
  static const baseCurrencyLabel = 'Base currency';
  static const baseCurrencyHelp =
      'Totals everywhere convert into this currency.';
  static const settingsSaved = 'Settings saved.';
  static const exchangeRateSection = 'Exchange rate';
  static String ratePerUnit(String base, String quote) => '$base per 1 $quote';
  static const exchangeRateHelp =
      'Used to convert between your currencies, set it to the rate you '
      'actually get.';
  static const rateSaved = 'Rate saved.';
  static const rateInvalid = 'Enter a rate above zero.';
  static const recurringSection = 'Recurring';
  static const recurringManage = 'Recurring entries';
  static const recurringManageHint = 'Salary, rent, subscriptions';

  // Recurring
  static const recurringTitle = 'Recurring entries';
  static const recurringEmptyTitle = 'Set it and forget it';
  static const recurringEmptyMessage =
      'Salary, rent, subscriptions, Perch can post them for you, or '
      "remind you when they're due.";
  static const addRule = 'New recurring entry';
  static const newRuleTitle = 'New recurring entry';
  static const editRuleTitle = 'Edit recurring entry';
  static const ruleDescriptionLabel = 'Description';
  static const ruleDescriptionHint = 'e.g. Rent';
  static const ruleDescriptionRequired = 'Give it a description.';
  static const frequencyLabel = 'Repeats';
  static const frequencyWeekly = 'Weekly';
  static const frequencyBiweekly = 'Every 2 weeks';
  static const frequencyMonthly = 'Monthly';
  static const frequencyYearly = 'Yearly';
  static const nextDueLabel = 'Next due';
  static const endDateLabel = 'Ends (optional)';
  static const noEndDate = 'No end date';
  static String foreignPriceLabel(String currency) => 'Priced in $currency';
  static String foreignPriceHelp(String currency) =>
      "For subscriptions billed in $currency, like Netflix. Perch reminds "
      "you when it's due and you confirm the exact amount charged that "
      'day, since the rate moves.';
  static String foreignAmountLabel(String currency) => '$currency price';
  static const autoPostLabel = 'Post automatically';
  static const autoPostHelp = 'Off means Perch asks you to confirm on the day.';
  static const autoPostForeignPriceHelp =
      "Not available here — the exact amount is confirmed by hand each "
      "time, since it's priced in another currency.";
  static const activeLabel = 'Active';
  static const activeHelp = 'Paused rules keep their place but stop posting.';
  static const ruleSaved = 'Rule saved.';
  static const ruleDeleted = 'Rule deleted.';
  static const deleteRuleTitle = 'Delete this rule?';
  static const deleteRuleAction = 'Delete rule';
  static const saveRule = 'Save rule';
  static const deleteRuleMessage =
      'Entries it already posted stay in your history.';
  static const pausedLabel = 'Paused';
  static String nextDueOn(String date) => 'next $date';

  // Stats
  static const statsInVsOut = 'Six months of in and out';
  static String statsYouSpent(String amount) => 'You spent $amount';
  static String statsLessThan(String amount, String month) =>
      '$amount less than $month. Nice.';
  static String statsMoreThan(String amount, String month) =>
      '$amount more than $month.';
  static String statsSameAs(String month) => 'About the same as $month.';
  static const statsWhereItWent = 'Where it went';
  static const statsOther = 'Other';
  static const statsNoSpending = 'No spending recorded this month.';
  static const statsEmptyTitle = 'Numbers need a little food';
  static const statsEmptyMessage =
      'Add some entries and the pictures will draw themselves.';

  // Due confirmations (Home)
  static const dueSection = 'Ready to confirm';
  static const confirmAction = 'Confirm';
  static const skipAction = 'Skip';
  static const confirmedMessage = 'Posted to your ledger.';
  static const foreignConfirmTitle = "What's the damage?";
  static const foreignPriceReferenceTag = 'reference';
  static String foreignConfirmMessage(String reference) =>
      'Reference price: $reference. Type in what was actually charged.';
  static const foreignConfirmEstimateNote =
      "Estimated from today's exchange rate — adjust to match your bank.";
  static const foreignConfirmRateMissing =
      "No exchange rate set, so this starts empty — add one in Settings "
      "for an estimate next time.";
  static const skippedMessage = 'Skipped this one.';

  // Web notice (browsers aren't a supported platform)
  static const webNoticeTitle = 'Perch lives on your device';
  static const webNoticeBodyPrimary =
      'Perch keeps your money notes in a private nest right on your phone '
      "or computer, nothing sits in a browser tab. That's by design: "
      'your data works offline and stays yours.';
  static const webNoticeBodySecondary =
      'To start perching, open the app on your phone or desktop.';

  // Spoken money (screen readers: sign and currency as words)
  static const spokenPlus = 'plus';
  static const spokenMinus = 'minus';
  static const spokenHidden = 'amount hidden';
  static String spokenCurrency(String currency) => switch (currency) {
    'HNL' => 'lempiras',
    'USD' => 'dollars',
    _ => currency,
  };
  static String spokenAmount(String? sign, String figure, String currency) =>
      [?sign, figure, spokenCurrency(currency)].join(' ');

  // Appearance
  static const themeModeTooltip = 'Appearance';
  static const themeSystem = 'System';
  static const themeLight = 'Light';
  static const themeDark = 'Dark';

  // Categories
  static const categoriesSection = 'Categories';
  static const categoriesManage = 'Your categories';
  static const categoriesManageHint =
      'Add, rename, reorder or tidy up what entries file under.';
  static const categoriesTitle = 'Categories';
  static const expenseCategories = 'Expense';
  static const incomeCategories = 'Income';
  static const archivedCategories = 'Archived';
  static const showArchived = 'Show';
  static const hideArchived = 'Hide';
  static const addCategory = 'Add category';
  static const newCategoryChip = 'New category';
  static const newCategoryTitle = 'New category';
  static const editCategoryTitle = 'Edit category';
  static const categoryNameLabel = 'Name';
  static const categoryNameRequired = 'Give the category a name.';
  static const categoryKindLabel = 'Kind';
  static const categoryKindExpense = 'Expense';
  static const categoryKindIncome = 'Income';
  static const categoryIconLabel = 'Icon';
  static String categoryIconOption(int n, int of) => 'Icon $n of $of';
  static const saveCategory = 'Save category';
  static const reorderHandle = 'Drag to reorder';
  static const noCategoriesOfKind = 'None yet.';
  static const categoryArchivedMeta = 'Archived';
  static String categoryUsageMeta(int entries, int rules) => [
    if (entries > 0) entries == 1 ? '1 entry' : '$entries entries',
    if (rules > 0) rules == 1 ? '1 recurring rule' : '$rules recurring rules',
  ].join(' · ');

  static const archiveCategoryAction = 'Archive category';
  static const unarchiveCategoryAction = 'Unarchive category';
  static const deleteCategoryAction = 'Delete category';
  static const mergeCategoryAction = 'Merge into another';
  static const mergeCategoriesConfirm = 'Merge categories';
  static String archiveCategoryTitle(String name) => 'Archive $name?';
  static const archiveCategoryMessage =
      "It leaves your pickers. Past entries keep the label, and you can "
      'unarchive it any time.';
  static String deleteCategoryTitle(String name) => 'Delete $name?';
  static const deleteCategoryMessage =
      "Nothing uses it yet. This can't be undone.";
  static const categoryBudgetEnds = ' Its budget ends too.';
  static String mergePickTitle(String name) => 'Merge $name into…';
  static const mergeNoTargets =
      'There is no other category of this kind to merge into.';
  static String mergeConfirmTitle(String from, String into) =>
      'Merge $from into $into?';
  static String mergeConfirmMessage(
    String from,
    String into,
    int entries,
    int rules,
    bool hasBudget,
  ) {
    final moving = categoryUsageMeta(entries, rules).replaceAll(' · ', ' and ');
    final what = moving.isEmpty
        ? 'Everything'
        : moving[0].toUpperCase() + moving.substring(1);
    final budget = hasBudget
        ? " $from's budget moves over too, unless $into already has one."
        : '';
    return '$what will move to $into, then $from is deleted.$budget '
        "This can't be undone.";
  }

  static const categorySaved = 'Category saved.';
  static const categoryArchived = 'Category archived.';
  static const categoryDeleted = 'Category deleted.';
  static String categoryMerged(String into) => 'Merged into $into.';
  static const categoriesReorderFailed =
      "Perch couldn't save that order. Try again.";
}
