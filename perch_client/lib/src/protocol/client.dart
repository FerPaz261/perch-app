/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:perch_client/src/protocol/accounts/account.dart' as _ilily978;
import 'package:perch_client/src/protocol/accounts/account_type.dart'
    as _i2tev5bp;
import 'package:perch_client/src/protocol/admin/admin_user_info.dart'
    as _imihv8ef;
import 'package:perch_client/src/protocol/budgets/budget.dart' as _ixfdnvq6;
import 'package:perch_client/src/protocol/categories/category.dart'
    as _ilroo6w0;
import 'package:perch_client/src/protocol/categories/category_kind.dart'
    as _ib51ftvu;
import 'package:perch_client/src/protocol/categories/category_usage.dart'
    as _iohl8d26;
import 'package:perch_client/src/protocol/dashboard/account_with_balance.dart'
    as _ij46lpd9;
import 'package:perch_client/src/protocol/dashboard/budget_status.dart'
    as _i321ptpc;
import 'package:perch_client/src/protocol/dashboard/dashboard_summary.dart'
    as _i6547dgw;
import 'package:perch_client/src/protocol/projects/project.dart' as _i258yzqr;
import 'package:perch_client/src/protocol/projects/project_contribution.dart'
    as _ixi3tk7o;
import 'package:perch_client/src/protocol/projects/project_with_progress.dart'
    as _igpg52gz;
import 'package:perch_client/src/protocol/recurring/recurrence_frequency.dart'
    as _i35kqamo;
import 'package:perch_client/src/protocol/recurring/recurring_rule.dart'
    as _iihh8wpp;
import 'package:perch_client/src/protocol/settings/exchange_rate.dart'
    as _iquho5ko;
import 'package:perch_client/src/protocol/settings/user_settings.dart'
    as _id0c106r;
import 'package:perch_client/src/protocol/stats/cashflow_point.dart'
    as _i172kdk4;
import 'package:perch_client/src/protocol/stats/category_spend.dart'
    as _ipor95de;
import 'package:perch_client/src/protocol/sync/sync_batch.dart' as _igxd561q;
import 'package:perch_client/src/protocol/sync/sync_pull_result.dart'
    as _iu8d33ri;
import 'package:perch_client/src/protocol/sync/sync_push_result.dart'
    as _iwm9b9ds;
import 'package:perch_client/src/protocol/transactions/money_transaction.dart'
    as _itfsuxtc;
import 'package:perch_client/src/protocol/transactions/month_activity.dart'
    as _idli7rzw;
import 'package:perch_client/src/protocol/transactions/transaction_type.dart'
    as _ircjz8ja;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:serverpod_database/serverpod_database.dart' as _isd;
import 'protocol.dart' as _il2as5qe;
import 'package:perch_client/migrations/migration_registry.dart';

/// Accounts and their server-computed balances.
/// {@category Endpoint}
class EndpointAccount extends _isc.EndpointRef {
  EndpointAccount(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'account';

  /// All live accounts with balances in their own currency and in the user's
  /// base currency. Balance = openingBalanceMinor + signed transaction sums.
  _ida.Future<List<_ij46lpd9.AccountWithBalance>> listWithBalances({
    required bool includeArchived,
  }) => caller.callServerEndpoint<List<_ij46lpd9.AccountWithBalance>>(
    'account',
    'listWithBalances',
    {'includeArchived': includeArchived},
  );

  _ida.Future<_ilily978.Account> createAccount({
    required String name,
    required _i2tev5bp.AccountType type,
    required String currency,
    required int openingBalanceMinor,
    required DateTime openingDate,
    required String iconId,
    required int colorIndex,
  }) => caller.callServerEndpoint<_ilily978.Account>(
    'account',
    'createAccount',
    {
      'name': name,
      'type': type,
      'currency': currency,
      'openingBalanceMinor': openingBalanceMinor,
      'openingDate': openingDate,
      'iconId': iconId,
      'colorIndex': colorIndex,
    },
  );

  /// Updates editable fields. The currency is fixed after creation because
  /// transactions denormalize it; create a new account instead.
  _ida.Future<_ilily978.Account> updateAccount({
    required _isc.UuidValue id,
    required String name,
    required _i2tev5bp.AccountType type,
    required int openingBalanceMinor,
    required DateTime openingDate,
    required String iconId,
    required int colorIndex,
    required bool archived,
  }) => caller.callServerEndpoint<_ilily978.Account>(
    'account',
    'updateAccount',
    {
      'id': id,
      'name': name,
      'type': type,
      'openingBalanceMinor': openingBalanceMinor,
      'openingDate': openingDate,
      'iconId': iconId,
      'colorIndex': colorIndex,
      'archived': archived,
    },
  );

  /// Soft-deletes the account and the ledger entries it owns. Incoming
  /// transfers recorded on other accounts are kept, so their history stays
  /// correct. Prefer archiving; deletion is for accounts created by mistake.
  _ida.Future<void> deleteAccount(_isc.UuidValue id) =>
      caller.callServerEndpoint<void>(
        'account',
        'deleteAccount',
        {'id': id},
      );
}

/// Admin-only user directory for `perch_admin`. [listUsers] and [setBlocked]
/// touch nothing besides identity. [deleteUser] is the one exception: it
/// writes blind deletes (by authUserId, no `SELECT` of the row contents)
/// against every financial table so "wipe this user" actually wipes them —
/// but it never reads or returns a single Account, MoneyTransaction,
/// Budget, Project, Category, or RecurringRule field.
/// {@category Endpoint}
class EndpointAdminUser extends _isc.EndpointRef {
  EndpointAdminUser(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'adminUser';

  /// All users whose email contains [search] (case-insensitive), most
  /// recently created first. Omit [search] for the full roster.
  _ida.Future<List<_imihv8ef.AdminUserInfo>> listUsers({String? search}) =>
      caller.callServerEndpoint<List<_imihv8ef.AdminUserInfo>>(
        'adminUser',
        'listUsers',
        {'search': search},
      );

  /// Blocks or unblocks a user's ability to sign in. Never touches their
  /// financial data — this only flips [AuthUser.blocked].
  _ida.Future<_imihv8ef.AdminUserInfo> setBlocked(
    _isc.UuidValue userId,
    bool blocked,
  ) => caller.callServerEndpoint<_imihv8ef.AdminUserInfo>(
    'adminUser',
    'setBlocked',
    {
      'userId': userId,
      'blocked': blocked,
    },
  );

  /// Permanently deletes the user's login and every row of their financial
  /// data. Never reads or returns any of it; only ids are ever touched. See
  /// [wipeAuthUser] for the shared implementation (also used by the
  /// self-service "delete my account" endpoint).
  _ida.Future<void> deleteUser(_isc.UuidValue userId) =>
      caller.callServerEndpoint<void>(
        'adminUser',
        'deleteUser',
        {'userId': userId},
      );
}

/// By extending [EmailIdpBaseEndpoint], the email identity provider endpoints
/// are made available on the server and enable the corresponding sign-in widget
/// on the client.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Always returns a account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// Monthly category budgets. One budget per category, set in the user's
/// base currency; the same amount applies to every month (v1).
/// {@category Endpoint}
class EndpointBudget extends _isc.EndpointRef {
  EndpointBudget(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'budget';

  /// Every expense category's standing for the month: budgeted ones first
  /// (most pressured first), then unbudgeted ones with spending, then the
  /// rest (suggestions). Income categories are not budgetable.
  _ida.Future<List<_i321ptpc.BudgetStatus>> statusForMonth(
    int year,
    int month,
  ) => caller.callServerEndpoint<List<_i321ptpc.BudgetStatus>>(
    'budget',
    'statusForMonth',
    {
      'year': year,
      'month': month,
    },
  );

  /// Creates or updates the budget for [categoryId].
  _ida.Future<_ixfdnvq6.Budget> upsertBudget({
    required _isc.UuidValue categoryId,
    required int amountMinor,
  }) => caller.callServerEndpoint<_ixfdnvq6.Budget>(
    'budget',
    'upsertBudget',
    {
      'categoryId': categoryId,
      'amountMinor': amountMinor,
    },
  );

  /// Removes the budget for [categoryId]. Soft delete like everything else,
  /// so the removal can travel as a tombstone during sync.
  _ida.Future<void> deleteBudget(_isc.UuidValue categoryId) =>
      caller.callServerEndpoint<void>(
        'budget',
        'deleteBudget',
        {'categoryId': categoryId},
      );
}

/// Category management. [CategoryKind] is fixed at creation. A category
/// that entries or recurring rules still use can't be deleted outright:
/// it is archived (hidden from pickers, history keeps its label) or merged
/// into another category of the same kind. The app's
/// LocalCategoryRepositoryImpl mirrors every rule and message here.
/// {@category Endpoint}
class EndpointCategory extends _isc.EndpointRef {
  EndpointCategory(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'category';

  _ida.Future<List<_ilroo6w0.Category>> list({required bool includeArchived}) =>
      caller.callServerEndpoint<List<_ilroo6w0.Category>>(
        'category',
        'list',
        {'includeArchived': includeArchived},
      );

  _ida.Future<_ilroo6w0.Category> createCategory({
    required String name,
    required String iconId,
    required _ib51ftvu.CategoryKind kind,
  }) => caller.callServerEndpoint<_ilroo6w0.Category>(
    'category',
    'createCategory',
    {
      'name': name,
      'iconId': iconId,
      'kind': kind,
    },
  );

  /// Renames, re-icons and archives/unarchives. Archiving also ends the
  /// category's budget: nothing new can land in it, so the budget would
  /// only track an empty line.
  _ida.Future<_ilroo6w0.Category> updateCategory({
    required _isc.UuidValue id,
    required String name,
    required String iconId,
    required bool archived,
  }) => caller.callServerEndpoint<_ilroo6w0.Category>(
    'category',
    'updateCategory',
    {
      'id': id,
      'name': name,
      'iconId': iconId,
      'archived': archived,
    },
  );

  /// Persists a new manual order; [orderedIds] is the full desired order.
  _ida.Future<void> reorder(List<_isc.UuidValue> orderedIds) =>
      caller.callServerEndpoint<void>(
        'category',
        'reorder',
        {'orderedIds': orderedIds},
      );

  /// What still points at the category, so the app can offer Delete only
  /// when it is unused, and say how much a merge moves.
  _ida.Future<_iohl8d26.CategoryUsage> usage(_isc.UuidValue id) =>
      caller.callServerEndpoint<_iohl8d26.CategoryUsage>(
        'category',
        'usage',
        {'id': id},
      );

  /// Soft-deletes an unused category (and its budget, if any). Refused
  /// while entries or recurring rules use it.
  _ida.Future<void> deleteCategory(_isc.UuidValue id) =>
      caller.callServerEndpoint<void>(
        'category',
        'deleteCategory',
        {'id': id},
      );

  /// Moves every entry and recurring rule from [sourceId] into [targetId],
  /// then deletes the source. The source's budget moves too, unless the
  /// target already has one (one live budget per category) — then it ends.
  _ida.Future<_ilroo6w0.Category> mergeCategory({
    required _isc.UuidValue sourceId,
    required _isc.UuidValue targetId,
  }) => caller.callServerEndpoint<_ilroo6w0.Category>(
    'category',
    'mergeCategory',
    {
      'sourceId': sourceId,
      'targetId': targetId,
    },
  );
}

/// Everything the Home screen needs in one round trip. [year]/[month] come
/// from the client so "this month" follows the user's clock, not the
/// server's.
/// {@category Endpoint}
class EndpointDashboard extends _isc.EndpointRef {
  EndpointDashboard(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'dashboard';

  _ida.Future<_i6547dgw.DashboardSummary> summary(
    int year,
    int month,
  ) => caller.callServerEndpoint<_i6547dgw.DashboardSummary>(
    'dashboard',
    'summary',
    {
      'year': year,
      'month': month,
    },
  );
}

/// Savings goals ("Plans") and the contributions that fund them. All
/// amounts are base-currency minor units.
/// {@category Endpoint}
class EndpointProject extends _isc.EndpointRef {
  EndpointProject(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'project';

  /// Projects with their saved totals, newest first.
  _ida.Future<List<_igpg52gz.ProjectWithProgress>> list({
    required bool includeArchived,
  }) => caller.callServerEndpoint<List<_igpg52gz.ProjectWithProgress>>(
    'project',
    'list',
    {'includeArchived': includeArchived},
  );

  _ida.Future<_i258yzqr.Project> createProject({
    required String name,
    required int targetAmountMinor,
    DateTime? targetDate,
    required String iconId,
    String? note,
  }) => caller.callServerEndpoint<_i258yzqr.Project>(
    'project',
    'createProject',
    {
      'name': name,
      'targetAmountMinor': targetAmountMinor,
      'targetDate': targetDate,
      'iconId': iconId,
      'note': note,
    },
  );

  _ida.Future<_i258yzqr.Project> updateProject({
    required _isc.UuidValue id,
    required String name,
    required int targetAmountMinor,
    DateTime? targetDate,
    required String iconId,
    String? note,
    required bool archived,
  }) => caller.callServerEndpoint<_i258yzqr.Project>(
    'project',
    'updateProject',
    {
      'id': id,
      'name': name,
      'targetAmountMinor': targetAmountMinor,
      'targetDate': targetDate,
      'iconId': iconId,
      'note': note,
      'archived': archived,
    },
  );

  /// Soft-deletes the project and its contributions together.
  _ida.Future<void> deleteProject(_isc.UuidValue id) =>
      caller.callServerEndpoint<void>(
        'project',
        'deleteProject',
        {'id': id},
      );

  /// A project's contribution history, newest first.
  _ida.Future<List<_ixi3tk7o.ProjectContribution>> contributions(
    _isc.UuidValue projectId,
  ) => caller.callServerEndpoint<List<_ixi3tk7o.ProjectContribution>>(
    'project',
    'contributions',
    {'projectId': projectId},
  );

  _ida.Future<_ixi3tk7o.ProjectContribution> addContribution({
    required _isc.UuidValue projectId,
    required int amountMinor,
    required DateTime date,
    String? note,
  }) => caller.callServerEndpoint<_ixi3tk7o.ProjectContribution>(
    'project',
    'addContribution',
    {
      'projectId': projectId,
      'amountMinor': amountMinor,
      'date': date,
      'note': note,
    },
  );

  _ida.Future<void> deleteContribution(_isc.UuidValue id) =>
      caller.callServerEndpoint<void>(
        'project',
        'deleteContribution',
        {'id': id},
      );
}

/// Scheduled income/expenses. Manual rules surface on Home for one-tap
/// confirmation; autoPost rules are posted by the daily future call.
/// {@category Endpoint}
class EndpointRecurring extends _isc.EndpointRef {
  EndpointRecurring(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'recurring';

  _ida.Future<List<_iihh8wpp.RecurringRule>> list() =>
      caller.callServerEndpoint<List<_iihh8wpp.RecurringRule>>(
        'recurring',
        'list',
        {},
      );

  /// Manual rules that are ready to confirm.
  _ida.Future<List<_iihh8wpp.RecurringRule>> due() =>
      caller.callServerEndpoint<List<_iihh8wpp.RecurringRule>>(
        'recurring',
        'due',
        {},
      );

  _ida.Future<_iihh8wpp.RecurringRule> createRule({
    required _isc.UuidValue accountId,
    _isc.UuidValue? categoryId,
    required _ircjz8ja.TransactionType type,
    required int amountMinor,
    int? foreignAmountMinor,
    String? foreignCurrency,
    required String description,
    required _i35kqamo.RecurrenceFrequency frequency,
    required DateTime nextDueDate,
    DateTime? endDate,
    required bool autoPost,
  }) => caller.callServerEndpoint<_iihh8wpp.RecurringRule>(
    'recurring',
    'createRule',
    {
      'accountId': accountId,
      'categoryId': categoryId,
      'type': type,
      'amountMinor': amountMinor,
      'foreignAmountMinor': foreignAmountMinor,
      'foreignCurrency': foreignCurrency,
      'description': description,
      'frequency': frequency,
      'nextDueDate': nextDueDate,
      'endDate': endDate,
      'autoPost': autoPost,
    },
  );

  _ida.Future<_iihh8wpp.RecurringRule> updateRule({
    required _isc.UuidValue id,
    required _isc.UuidValue accountId,
    _isc.UuidValue? categoryId,
    required _ircjz8ja.TransactionType type,
    required int amountMinor,
    int? foreignAmountMinor,
    String? foreignCurrency,
    required String description,
    required _i35kqamo.RecurrenceFrequency frequency,
    required DateTime nextDueDate,
    DateTime? endDate,
    required bool autoPost,
    required bool active,
  }) => caller.callServerEndpoint<_iihh8wpp.RecurringRule>(
    'recurring',
    'updateRule',
    {
      'id': id,
      'accountId': accountId,
      'categoryId': categoryId,
      'type': type,
      'amountMinor': amountMinor,
      'foreignAmountMinor': foreignAmountMinor,
      'foreignCurrency': foreignCurrency,
      'description': description,
      'frequency': frequency,
      'nextDueDate': nextDueDate,
      'endDate': endDate,
      'autoPost': autoPost,
      'active': active,
    },
  );

  _ida.Future<void> deleteRule(_isc.UuidValue id) =>
      caller.callServerEndpoint<void>(
        'recurring',
        'deleteRule',
        {'id': id},
      );

  /// Posts the due occurrence as a ledger entry and advances the rule.
  /// [amountMinor] overrides the rule's stored amount for this occurrence
  /// only — the day's actual charge for a foreign-priced rule, typed in by
  /// hand — and becomes the rule's new stored amount going forward.
  _ida.Future<_iihh8wpp.RecurringRule> confirm(
    _isc.UuidValue id, {
    int? amountMinor,
  }) => caller.callServerEndpoint<_iihh8wpp.RecurringRule>(
    'recurring',
    'confirm',
    {
      'id': id,
      'amountMinor': amountMinor,
    },
  );

  /// Advances past the due occurrence without posting it.
  _ida.Future<_iihh8wpp.RecurringRule> skip(_isc.UuidValue id) =>
      caller.callServerEndpoint<_iihh8wpp.RecurringRule>(
        'recurring',
        'skip',
        {'id': id},
      );
}

/// User settings, first-run bootstrap, and exchange rates.
/// {@category Endpoint}
class EndpointSettings extends _isc.EndpointRef {
  EndpointSettings(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'settings';

  /// The user's settings, or null when onboarding hasn't completed yet.
  _ida.Future<_id0c106r.UserSettings?> getSettings() =>
      caller.callServerEndpoint<_id0c106r.UserSettings?>(
        'settings',
        'getSettings',
        {},
      );

  /// First-run setup: creates settings, seeds starter categories, and creates
  /// a default USD rate. Idempotent — returns existing settings if present.
  _ida.Future<_id0c106r.UserSettings> bootstrap(
    String displayName,
    String baseCurrency, {
    required String languageCode,
  }) => caller.callServerEndpoint<_id0c106r.UserSettings>(
    'settings',
    'bootstrap',
    {
      'displayName': displayName,
      'baseCurrency': baseCurrency,
      'languageCode': languageCode,
    },
  );

  _ida.Future<_id0c106r.UserSettings> updateSettings(
    String displayName,
    String baseCurrency,
  ) => caller.callServerEndpoint<_id0c106r.UserSettings>(
    'settings',
    'updateSettings',
    {
      'displayName': displayName,
      'baseCurrency': baseCurrency,
    },
  );

  _ida.Future<List<_iquho5ko.ExchangeRate>> listExchangeRates() =>
      caller.callServerEndpoint<List<_iquho5ko.ExchangeRate>>(
        'settings',
        'listExchangeRates',
        {},
      );

  /// Creates or updates the rate for [quoteCurrency] (base units per 1 unit).
  _ida.Future<_iquho5ko.ExchangeRate> setExchangeRate(
    String quoteCurrency,
    double rate,
  ) => caller.callServerEndpoint<_iquho5ko.ExchangeRate>(
    'settings',
    'setExchangeRate',
    {
      'quoteCurrency': quoteCurrency,
      'rate': rate,
    },
  );

  /// Permanently deletes the caller's own login and every row of their
  /// financial data. [userId] is always `session.authUserId` — there is no
  /// parameter to override it, so this can only ever delete the account
  /// making the request (the RLS-style guarantee: the target always matches
  /// the requester's id).
  _ida.Future<void> deleteMyAccount() => caller.callServerEndpoint<void>(
    'settings',
    'deleteMyAccount',
    {},
  );
}

/// Aggregations behind the Stats screen. All amounts are converted to the
/// user's base currency.
/// {@category Endpoint}
class EndpointStats extends _isc.EndpointRef {
  EndpointStats(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'stats';

  /// Spending per category for one month, largest first. Uncategorized
  /// expenses are excluded (they have no label to rank under).
  _ida.Future<List<_ipor95de.CategorySpend>> categorySpend(
    int year,
    int month,
  ) => caller.callServerEndpoint<List<_ipor95de.CategorySpend>>(
    'stats',
    'categorySpend',
    {
      'year': year,
      'month': month,
    },
  );

  /// Income and expenses for the [months] calendar months ending at
  /// [year]/[month], oldest first. Months without entries come back as
  /// zeros so charts keep a steady axis.
  _ida.Future<List<_i172kdk4.CashflowPoint>> cashflow(
    int year,
    int month, {
    required int months,
  }) => caller.callServerEndpoint<List<_i172kdk4.CashflowPoint>>(
    'stats',
    'cashflow',
    {
      'year': year,
      'month': month,
      'months': months,
    },
  );
}

/// Device <-> account sync (WatermelonDB-style delta protocol).
///
/// Pushes are idempotent last-writer-wins upserts by UUID primary key, so a
/// retry after a dropped connection can't double-apply. Pulls are
/// updatedAt-cursor deltas that include soft-deleted rows — those are the
/// tombstones. Timestamps are server-authoritative: accepted pushes are
/// re-stamped with server time and the next pull cursor is always
/// [SyncPullResult.serverNow], never the device clock.
/// {@category Endpoint}
class EndpointSync extends _isc.EndpointRef {
  EndpointSync(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'sync';

  /// "Move this device's data into your account". Every local row arrives
  /// with its device-minted UUIDv7 id kept, except for two singletons that
  /// get re-targeted onto the account's existing row first: [UserSettings]
  /// (DB-enforced one row per account) and [ExchangeRate] (DB-enforced one
  /// row per account+currency). Without this, a device that was never
  /// linked before — e.g. it ran its own local onboarding — would insert a
  /// second settings row and hit the unique index, aborting the whole
  /// batch. Re-targeting the id lets the ordinary LWW upsert in [push]
  /// settle it the same way as every other row: newest [Base.updatedAt]
  /// wins, oldest is dropped.
  _ida.Future<_iwm9b9ds.SyncPushResult> adopt(_igxd561q.SyncBatch batch) =>
      caller.callServerEndpoint<_iwm9b9ds.SyncPushResult>(
        'sync',
        'adopt',
        {'batch': batch},
      );

  /// Applies one batch of device rows, parents before children so foreign
  /// keys hold. Ownership is stamped server-side regardless of what the
  /// device sent.
  _ida.Future<_iwm9b9ds.SyncPushResult> push(_igxd561q.SyncBatch batch) =>
      caller.callServerEndpoint<_iwm9b9ds.SyncPushResult>(
        'sync',
        'push',
        {'batch': batch},
      );

  /// Everything of the user's that changed since [since] (server time),
  /// tombstones included. Pass null for a full pull (fresh device).
  _ida.Future<_iu8d33ri.SyncPullResult> pull(DateTime? since) =>
      caller.callServerEndpoint<_iu8d33ri.SyncPullResult>(
        'sync',
        'pull',
        {'since': since},
      );
}

/// Ledger entries: month listing (the Excel-sheet unit of thought),
/// creation/edit/removal, and transfers between accounts.
/// {@category Endpoint}
class EndpointTransaction extends _isc.EndpointRef {
  EndpointTransaction(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'transaction';

  /// One month of entries, newest first, plus income/expense totals in the
  /// user's base currency (transfers excluded from totals). [accountId]
  /// matches entries the account owns and incoming transfers.
  _ida.Future<_idli7rzw.MonthActivity> listMonth(
    int year,
    int month, {
    _isc.UuidValue? accountId,
    _isc.UuidValue? categoryId,
    _ircjz8ja.TransactionType? type,
    String? search,
  }) => caller.callServerEndpoint<_idli7rzw.MonthActivity>(
    'transaction',
    'listMonth',
    {
      'year': year,
      'month': month,
      'accountId': accountId,
      'categoryId': categoryId,
      'type': type,
      'search': search,
    },
  );

  _ida.Future<_itfsuxtc.MoneyTransaction> createTransaction({
    required _isc.UuidValue accountId,
    required _ircjz8ja.TransactionType type,
    required int amountMinor,
    required DateTime date,
    _isc.UuidValue? categoryId,
    _isc.UuidValue? counterAccountId,
    int? counterAmountMinor,
    String? note,
    _isc.UuidValue? projectId,
  }) => caller.callServerEndpoint<_itfsuxtc.MoneyTransaction>(
    'transaction',
    'createTransaction',
    {
      'accountId': accountId,
      'type': type,
      'amountMinor': amountMinor,
      'date': date,
      'categoryId': categoryId,
      'counterAccountId': counterAccountId,
      'counterAmountMinor': counterAmountMinor,
      'note': note,
      'projectId': projectId,
    },
  );

  _ida.Future<_itfsuxtc.MoneyTransaction> updateTransaction({
    required _isc.UuidValue id,
    required _isc.UuidValue accountId,
    required _ircjz8ja.TransactionType type,
    required int amountMinor,
    required DateTime date,
    _isc.UuidValue? categoryId,
    _isc.UuidValue? counterAccountId,
    int? counterAmountMinor,
    String? note,
    _isc.UuidValue? projectId,
  }) => caller.callServerEndpoint<_itfsuxtc.MoneyTransaction>(
    'transaction',
    'updateTransaction',
    {
      'id': id,
      'accountId': accountId,
      'type': type,
      'amountMinor': amountMinor,
      'date': date,
      'categoryId': categoryId,
      'counterAccountId': counterAccountId,
      'counterAmountMinor': counterAmountMinor,
      'note': note,
      'projectId': projectId,
    },
  );

  _ida.Future<void> deleteTransaction(_isc.UuidValue id) =>
      caller.callServerEndpoint<void>(
        'transaction',
        'deleteTransaction',
        {'id': id},
      );

  /// Category ids of the most recently used categories, for smart defaults
  /// in the add sheet.
  _ida.Future<List<_isc.UuidValue>> recentCategoryIds({required int limit}) =>
      caller.callServerEndpoint<List<_isc.UuidValue>>(
        'transaction',
        'recentCategoryIds',
        {'limit': limit},
      );
}

class Modules {
  Modules(Client client) {
    serverpod_auth_idp = _iaic.Caller(client);
    serverpod_auth_core = _iacc.Caller(client);
  }

  late final _iaic.Caller serverpod_auth_idp;

  late final _iacc.Caller serverpod_auth_core;
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       ) {
    account = EndpointAccount(this);
    adminUser = EndpointAdminUser(this);
    emailIdp = EndpointEmailIdp(this);
    jwtRefresh = EndpointJwtRefresh(this);
    budget = EndpointBudget(this);
    category = EndpointCategory(this);
    dashboard = EndpointDashboard(this);
    project = EndpointProject(this);
    recurring = EndpointRecurring(this);
    settings = EndpointSettings(this);
    stats = EndpointStats(this);
    sync = EndpointSync(this);
    transaction = EndpointTransaction(this);
    modules = Modules(this);
  }

  late final EndpointAccount account;

  late final EndpointAdminUser adminUser;

  late final EndpointEmailIdp emailIdp;

  late final EndpointJwtRefresh jwtRefresh;

  late final EndpointBudget budget;

  late final EndpointCategory category;

  late final EndpointDashboard dashboard;

  late final EndpointProject project;

  late final EndpointRecurring recurring;

  late final EndpointSettings settings;

  late final EndpointStats stats;

  late final EndpointSync sync;

  late final EndpointTransaction transaction;

  late final Modules modules;

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'account': account,
    'adminUser': adminUser,
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'budget': budget,
    'category': category,
    'dashboard': dashboard,
    'project': project,
    'recurring': recurring,
    'settings': settings,
    'stats': stats,
    'sync': sync,
    'transaction': transaction,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };

  /// Creates a new client-side database session for the given path.
  ///
  /// The [path] is the file path to the SQLite database file. Since SQLite uses
  /// WAL mode, note that `[path]-shm` and `[path]-wal` files might also exist
  /// transiently for the database while the session is open.
  ///
  /// If [runMigrations] is true, pending migrations will be applied when
  /// opening the database. Be careful when setting this to false, as it might
  /// lead to inconsistencies between the models and the database.
  ///
  /// If [isDebugMode] is true, the database integrity will be verified after
  /// the migrations are applied to provide feedback of possible issues. On a
  /// Flutter application, this should be set to [kDebugMode].
  _ida.Future<_isd.ClientDatabaseSession> createSession(
    String path, {
    bool runMigrations = true,
    bool isDebugMode = false,
  }) async {
    return await _isd.ClientDatabaseSession.open(
      path,
      _il2as5qe.Protocol(),
      clientMigrations: MigrationRegistry.migrations,
      runMigrations: runMigrations,
      isDebugMode: isDebugMode,
    );
  }
}
