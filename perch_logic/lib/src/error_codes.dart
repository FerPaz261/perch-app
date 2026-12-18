/// Stable validation error codes shared between client repositories and the
/// backend. Each code travels alongside a fallback English message so callers
/// can localize errors cleanly without parsing human prose.
enum PerchErrorCode {
  importInvalidFile,
  onboardingRequired,
  settingsNotFound,
  missingExchangeRate,
  unsupportedCurrency,
  displayNameRequired,
  rateMustBePositive,
  accountNameRequired,
  accountNotFound,
  categoryNameRequired,
  categoryNotFound,
  categoryInUse,
  categoryMergeIntoSelf,
  categoryMergeAcrossKinds,
  categoryDuplicate,
  categoryNotIncome,
  categoryNotExpense,
  invalidMonth,
  amountMustBePositive,
  transferNoCategory,
  transferDestinationRequired,
  transferSameAccount,
  crossCurrencyAmountRequired,
  destinationOnlyForTransfers,
  projectNotFound,
  entryNotFound,
  budgetAmountMustBePositive,
  budgetExpenseCategoriesOnly,
  contributionNotFound,
  planNameRequired,
  planTargetMustBePositive,
  planNotFound,
  recurringNotDueYet,
  recurringDescriptionRequired,
  recurringTransfersUnsupported,
  foreignPriceIncomplete,
  foreignPriceRequiresManualConfirm,
  foreignPriceSameCurrency,
  recurringRuleNotFound;

  static PerchErrorCode? tryParse(String? raw) {
    if (raw == null) return null;
    for (final value in values) {
      if (value.name == raw) return value;
    }
    return null;
  }
}
