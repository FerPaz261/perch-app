import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../../core/strings/app_strings.dart';

/// Display name for an account type ("Checking", "Card").
String accountTypeLabel(AccountType type) => switch (type) {
  AccountType.checking => AppStrings.accountTypeChecking,
  AccountType.savings => AppStrings.accountTypeSavings,
  AccountType.cash => AppStrings.accountTypeCash,
  AccountType.creditCard => AppStrings.accountTypeCard,
};
