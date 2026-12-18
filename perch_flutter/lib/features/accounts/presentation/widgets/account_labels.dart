import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../../core/l10n/l10n.dart';

/// Localized display name for an account type ("Checking", "Card").
String accountTypeLabel(AppLocalizations l10n, AccountType type) =>
    switch (type) {
      AccountType.checking => l10n.accountTypeChecking,
      AccountType.savings => l10n.accountTypeSavings,
      AccountType.cash => l10n.accountTypeCash,
      AccountType.creditCard => l10n.accountTypeCard,
    };
