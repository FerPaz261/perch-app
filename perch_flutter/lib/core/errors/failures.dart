import 'package:equatable/equatable.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;
import 'package:perch_logic/perch_logic.dart' as logic;

import '../l10n/l10n.dart';

/// Typed error codes for sign-in, account creation, and password reset flows.
enum AuthErrorCode {
  emailInvalid,
  passwordMissing,
  passwordTooWeak,
  codeMissing,
  wrongCredentials,
  tooManyAttempts,
  codeWrong,
  createAccountCodeWrong,
  codeExpired,
  passwordRejected;

  String localize(AppLocalizations l10n) => switch (this) {
    AuthErrorCode.emailInvalid => l10n.authEmailInvalid,
    AuthErrorCode.passwordMissing => l10n.authPasswordMissing,
    AuthErrorCode.passwordTooWeak => l10n.authPasswordTooWeak,
    AuthErrorCode.codeMissing => l10n.authCodeMissing,
    AuthErrorCode.wrongCredentials => l10n.authWrongCredentials,
    AuthErrorCode.tooManyAttempts => l10n.authTooManyAttempts,
    AuthErrorCode.codeWrong => l10n.authCodeWrong,
    AuthErrorCode.createAccountCodeWrong => l10n.createAccountCodeWrong,
    AuthErrorCode.codeExpired => l10n.authCodeExpired,
    AuthErrorCode.passwordRejected => l10n.authPasswordRejected,
  };
}

/// Domain-level error surfaced to the UI. Repositories catch transport and
/// validation exceptions and translate them into one of these, so presentation
/// resolves localized copy in the active language at display time.
sealed class Failure extends Equatable {
  const Failure();

  String localize(AppLocalizations l10n);

  @override
  List<Object?> get props => [];
}

final class NetworkFailure extends Failure {
  const NetworkFailure();

  @override
  String localize(AppLocalizations l10n) => l10n.errorNetwork;
}

final class ServerFailure extends Failure {
  const ServerFailure();

  @override
  String localize(AppLocalizations l10n) => l10n.errorServer;
}

final class AuthFailure extends Failure {
  const AuthFailure();

  @override
  String localize(AppLocalizations l10n) => l10n.errorAuth;
}

final class AuthValidationFailure extends Failure {
  const AuthValidationFailure(this.code);

  final AuthErrorCode code;

  @override
  String localize(AppLocalizations l10n) => code.localize(l10n);

  @override
  List<Object?> get props => [code];
}

final class ValidationFailure extends Failure {
  const ValidationFailure({
    required this.fallbackMessage,
    this.code,
    this.args = const [],
  });

  final String fallbackMessage;
  final logic.PerchErrorCode? code;
  final List<String> args;

  @override
  String localize(AppLocalizations l10n) {
    final c = code;
    if (c == null) return fallbackMessage;
    String arg(int index) => index < args.length ? args[index] : '';
    return switch (c) {
      logic.PerchErrorCode.importInvalidFile => l10n.importInvalidFile,
      logic.PerchErrorCode.onboardingRequired => l10n.valOnboardingRequired,
      logic.PerchErrorCode.settingsNotFound => l10n.valSettingsNotFound,
      logic.PerchErrorCode.missingExchangeRate => l10n.valMissingExchangeRate(
        arg(0),
      ),
      logic.PerchErrorCode.unsupportedCurrency => l10n.valUnsupportedCurrency(
        arg(0),
      ),
      logic.PerchErrorCode.displayNameRequired => l10n.valDisplayNameRequired,
      logic.PerchErrorCode.rateMustBePositive => l10n.valRateMustBePositive,
      logic.PerchErrorCode.accountNameRequired => l10n.accountNameRequired,
      logic.PerchErrorCode.accountNotFound => l10n.valAccountNotFound,
      logic.PerchErrorCode.categoryNameRequired => l10n.categoryNameRequired,
      logic.PerchErrorCode.categoryNotFound => l10n.valCategoryNotFound,
      logic.PerchErrorCode.categoryInUse => l10n.valCategoryInUse,
      logic.PerchErrorCode.categoryMergeIntoSelf =>
        l10n.valCategoryMergeIntoSelf,
      logic.PerchErrorCode.categoryMergeAcrossKinds =>
        l10n.valCategoryMergeAcrossKinds,
      logic.PerchErrorCode.categoryDuplicate => l10n.valCategoryDuplicate(
        arg(0),
      ),
      logic.PerchErrorCode.categoryNotIncome => l10n.valCategoryNotIncome(
        arg(0),
      ),
      logic.PerchErrorCode.categoryNotExpense => l10n.valCategoryNotExpense(
        arg(0),
      ),
      logic.PerchErrorCode.invalidMonth => l10n.valInvalidMonth,
      logic.PerchErrorCode.amountMustBePositive => l10n.valAmountMustBePositive,
      logic.PerchErrorCode.transferNoCategory => l10n.valTransferNoCategory,
      logic.PerchErrorCode.transferDestinationRequired =>
        l10n.valTransferDestinationRequired,
      logic.PerchErrorCode.transferSameAccount => l10n.valTransferSameAccount,
      logic.PerchErrorCode.crossCurrencyAmountRequired =>
        l10n.valCrossCurrencyAmountRequired(arg(0), arg(1)),
      logic.PerchErrorCode.destinationOnlyForTransfers =>
        l10n.valDestinationOnlyForTransfers,
      logic.PerchErrorCode.projectNotFound => l10n.valProjectNotFound,
      logic.PerchErrorCode.entryNotFound => l10n.valEntryNotFound,
      logic.PerchErrorCode.budgetAmountMustBePositive =>
        l10n.valBudgetAmountMustBePositive,
      logic.PerchErrorCode.budgetExpenseCategoriesOnly =>
        l10n.valBudgetExpenseCategoriesOnly,
      logic.PerchErrorCode.contributionNotFound => l10n.valContributionNotFound,
      logic.PerchErrorCode.planNameRequired => l10n.planNameRequired,
      logic.PerchErrorCode.planTargetMustBePositive => l10n.planTargetInvalid,
      logic.PerchErrorCode.planNotFound => l10n.valPlanNotFound,
      logic.PerchErrorCode.recurringNotDueYet => l10n.valRecurringNotDueYet,
      logic.PerchErrorCode.recurringDescriptionRequired =>
        l10n.valRecurringDescriptionRequired,
      logic.PerchErrorCode.recurringTransfersUnsupported =>
        l10n.valRecurringTransfersUnsupported,
      logic.PerchErrorCode.foreignPriceIncomplete =>
        l10n.valForeignPriceIncomplete,
      logic.PerchErrorCode.foreignPriceRequiresManualConfirm =>
        l10n.valForeignPriceRequiresManualConfirm,
      logic.PerchErrorCode.foreignPriceSameCurrency =>
        l10n.valForeignPriceSameCurrency(arg(0)),
      logic.PerchErrorCode.recurringRuleNotFound =>
        l10n.valRecurringRuleNotFound,
    };
  }

  @override
  List<Object?> get props => [fallbackMessage, code, args];
}

final class OnboardingNameRequiredFailure extends Failure {
  const OnboardingNameRequiredFailure();

  @override
  String localize(AppLocalizations l10n) => l10n.onboardingNameRequired;
}

final class UnexpectedFailure extends Failure {
  const UnexpectedFailure();

  @override
  String localize(AppLocalizations l10n) => l10n.errorUnexpected;
}

/// Maps any thrown object to a [Failure].
Failure failureFrom(Object error) {
  if (error is PerchException) {
    return ValidationFailure(
      fallbackMessage: error.message,
      code: logic.PerchErrorCode.tryParse(error.code),
      args: error.args ?? const [],
    );
  }
  if (error is ServerpodClientUnauthorized ||
      error is ServerpodClientForbidden) {
    return const AuthFailure();
  }
  // Socket errors, timeouts and refused connections. Must precede the
  // catch-all below: it is also a ServerpodClientException.
  if (error is ServerpodClientNetworkException) return const NetworkFailure();
  if (error is ServerpodClientException) return const ServerFailure();
  if (error is Failure) return error;
  return const UnexpectedFailure();
}
