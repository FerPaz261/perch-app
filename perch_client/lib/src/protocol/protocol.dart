/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:perch_client/src/protocol/admin/admin_user_info.dart'
    as _imihv8ef;
import 'package:perch_client/src/protocol/categories/category.dart'
    as _ilroo6w0;
import 'package:perch_client/src/protocol/dashboard/account_with_balance.dart'
    as _ij46lpd9;
import 'package:perch_client/src/protocol/dashboard/budget_status.dart'
    as _i321ptpc;
import 'package:perch_client/src/protocol/projects/project_contribution.dart'
    as _ixi3tk7o;
import 'package:perch_client/src/protocol/projects/project_with_progress.dart'
    as _igpg52gz;
import 'package:perch_client/src/protocol/recurring/recurring_rule.dart'
    as _iihh8wpp;
import 'package:perch_client/src/protocol/settings/exchange_rate.dart'
    as _iquho5ko;
import 'package:perch_client/src/protocol/stats/cashflow_point.dart'
    as _i172kdk4;
import 'package:perch_client/src/protocol/stats/category_spend.dart'
    as _ipor95de;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:serverpod_database/serverpod_database.dart' as _isd;
import 'accounts/account.dart' as _iz2jf14v;
import 'accounts/account_type.dart' as _iguutq5v;
import 'admin/admin_user_info.dart' as _iqis03ny;
import 'base/base.dart' as _izgnc5au;
import 'base/perch_exception.dart' as _iypkvirz;
import 'budgets/budget.dart' as _idtyoogy;
import 'categories/category.dart' as _iwxpkdmg;
import 'categories/category_kind.dart' as _ivfrzjsz;
import 'categories/category_usage.dart' as _iw8mhnol;
import 'dashboard/account_with_balance.dart' as _ikdftuhb;
import 'dashboard/budget_status.dart' as _im2l3ygq;
import 'dashboard/currency_total.dart' as _imo48aci;
import 'dashboard/dashboard_summary.dart' as _i3wz8gxu;
import 'projects/project.dart' as _il77500d;
import 'projects/project_contribution.dart' as _igr7dy5i;
import 'projects/project_with_progress.dart' as _iazeflic;
import 'recurring/recurrence_frequency.dart' as _ili04y6g;
import 'recurring/recurring_rule.dart' as _ivtg71qe;
import 'settings/exchange_rate.dart' as _i4ehb2gx;
import 'settings/user_settings.dart' as _i99f9doz;
import 'stats/cashflow_point.dart' as _i5vz5bz6;
import 'stats/category_spend.dart' as _izbql8ug;
import 'sync/sync_batch.dart' as _ibfcfzhj;
import 'sync/sync_outbox_entry.dart' as _ikzi06kl;
import 'sync/sync_pull_result.dart' as _iwcjgezj;
import 'sync/sync_push_result.dart' as _i4jawf6o;
import 'transactions/money_transaction.dart' as _i5dav7qh;
import 'transactions/month_activity.dart' as _i4w5gohu;
import 'transactions/transaction_type.dart' as _ijg0uxum;
export 'accounts/account.dart';
export 'accounts/account_type.dart';
export 'admin/admin_user_info.dart';
export 'budgets/budget.dart';
export 'categories/category.dart';
export 'projects/project.dart';
export 'projects/project_contribution.dart';
export 'recurring/recurring_rule.dart';
export 'settings/exchange_rate.dart';
export 'settings/user_settings.dart';
export 'transactions/money_transaction.dart';
export 'base/base.dart';
export 'base/perch_exception.dart';
export 'categories/category_kind.dart';
export 'categories/category_usage.dart';
export 'dashboard/account_with_balance.dart';
export 'dashboard/budget_status.dart';
export 'dashboard/currency_total.dart';
export 'dashboard/dashboard_summary.dart';
export 'projects/project_with_progress.dart';
export 'recurring/recurrence_frequency.dart';
export 'stats/cashflow_point.dart';
export 'stats/category_spend.dart';
export 'sync/sync_batch.dart';
export 'sync/sync_outbox_entry.dart';
export 'sync/sync_pull_result.dart';
export 'sync/sync_push_result.dart';
export 'transactions/month_activity.dart';
export 'transactions/transaction_type.dart';
export 'client.dart';

class Protocol extends _isd.DatabaseSerializationManager
    implements _isd.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_iz2jf14v.Account>,
          _isc.getType<_iguutq5v.AccountType>,
          _isc.getType<_iqis03ny.AdminUserInfo>,
          _isc.getType<_idtyoogy.Budget>,
          _isc.getType<_iwxpkdmg.Category>,
          _isc.getType<_il77500d.Project>,
          _isc.getType<_igr7dy5i.ProjectContribution>,
          _isc.getType<_ivtg71qe.RecurringRule>,
          _isc.getType<_i4ehb2gx.ExchangeRate>,
          _isc.getType<_i99f9doz.UserSettings>,
          _isc.getType<_i5dav7qh.MoneyTransaction>,
          _isc.getType<_izgnc5au.Base>,
          _isc.getType<_iypkvirz.PerchException>,
          _isc.getType<_ivfrzjsz.CategoryKind>,
          _isc.getType<_iw8mhnol.CategoryUsage>,
          _isc.getType<_ikdftuhb.AccountWithBalance>,
          _isc.getType<_im2l3ygq.BudgetStatus>,
          _isc.getType<_imo48aci.CurrencyTotal>,
          _isc.getType<_i3wz8gxu.DashboardSummary>,
          _isc.getType<_iazeflic.ProjectWithProgress>,
          _isc.getType<_ili04y6g.RecurrenceFrequency>,
          _isc.getType<_i5vz5bz6.CashflowPoint>,
          _isc.getType<_izbql8ug.CategorySpend>,
          _isc.getType<_ibfcfzhj.SyncBatch>,
          _isc.getType<_ikzi06kl.SyncOutboxEntry>,
          _isc.getType<_iwcjgezj.SyncPullResult>,
          _isc.getType<_i4jawf6o.SyncPushResult>,
          _isc.getType<_i4w5gohu.MonthActivity>,
          _isc.getType<_ijg0uxum.TransactionType>,
          _isc.getType<_iz2jf14v.Account?>,
          _isc.getType<_iguutq5v.AccountType?>,
          _isc.getType<_iqis03ny.AdminUserInfo?>,
          _isc.getType<_idtyoogy.Budget?>,
          _isc.getType<_iwxpkdmg.Category?>,
          _isc.getType<_il77500d.Project?>,
          _isc.getType<_igr7dy5i.ProjectContribution?>,
          _isc.getType<_ivtg71qe.RecurringRule?>,
          _isc.getType<_i4ehb2gx.ExchangeRate?>,
          _isc.getType<_i99f9doz.UserSettings?>,
          _isc.getType<_i5dav7qh.MoneyTransaction?>,
          _isc.getType<_izgnc5au.Base?>,
          _isc.getType<_iypkvirz.PerchException?>,
          _isc.getType<_ivfrzjsz.CategoryKind?>,
          _isc.getType<_iw8mhnol.CategoryUsage?>,
          _isc.getType<_ikdftuhb.AccountWithBalance?>,
          _isc.getType<_im2l3ygq.BudgetStatus?>,
          _isc.getType<_imo48aci.CurrencyTotal?>,
          _isc.getType<_i3wz8gxu.DashboardSummary?>,
          _isc.getType<_iazeflic.ProjectWithProgress?>,
          _isc.getType<_ili04y6g.RecurrenceFrequency?>,
          _isc.getType<_i5vz5bz6.CashflowPoint?>,
          _isc.getType<_izbql8ug.CategorySpend?>,
          _isc.getType<_ibfcfzhj.SyncBatch?>,
          _isc.getType<_ikzi06kl.SyncOutboxEntry?>,
          _isc.getType<_iwcjgezj.SyncPullResult?>,
          _isc.getType<_i4jawf6o.SyncPushResult?>,
          _isc.getType<_i4w5gohu.MonthActivity?>,
          _isc.getType<_ijg0uxum.TransactionType?>,
          _isc.getType<List<String>>,
          _isc.getType<List<String>?>,
          _isc.getType<List<_imo48aci.CurrencyTotal>>,
          _isc.getType<List<_ikdftuhb.AccountWithBalance>>,
          _isc.getType<List<_im2l3ygq.BudgetStatus>>,
          _isc.getType<List<_ivtg71qe.RecurringRule>>,
          _isc.getType<List<_i5dav7qh.MoneyTransaction>>,
          _isc.getType<List<_i99f9doz.UserSettings>>,
          _isc.getType<List<_i4ehb2gx.ExchangeRate>>,
          _isc.getType<List<_iz2jf14v.Account>>,
          _isc.getType<List<_iwxpkdmg.Category>>,
          _isc.getType<List<_il77500d.Project>>,
          _isc.getType<List<_idtyoogy.Budget>>,
          _isc.getType<List<_igr7dy5i.ProjectContribution>>,
          _isc.getType<List<_ij46lpd9.AccountWithBalance>>,
          _isc.getType<List<_imihv8ef.AdminUserInfo>>,
          _isc.getType<List<_i321ptpc.BudgetStatus>>,
          _isc.getType<List<_ilroo6w0.Category>>,
          _isc.getType<List<_isc.UuidValue>>,
          _isc.getType<List<_igpg52gz.ProjectWithProgress>>,
          _isc.getType<List<_ixi3tk7o.ProjectContribution>>,
          _isc.getType<List<_iihh8wpp.RecurringRule>>,
          _isc.getType<List<_iquho5ko.ExchangeRate>>,
          _isc.getType<List<_ipor95de.CategorySpend>>,
          _isc.getType<List<_i172kdk4.CashflowPoint>>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'Account',
          'AccountType',
          'AdminUserInfo',
          'Budget',
          'Category',
          'Project',
          'ProjectContribution',
          'RecurringRule',
          'ExchangeRate',
          'UserSettings',
          'MoneyTransaction',
          'Base',
          'PerchException',
          'CategoryKind',
          'CategoryUsage',
          'AccountWithBalance',
          'BudgetStatus',
          'CurrencyTotal',
          'DashboardSummary',
          'ProjectWithProgress',
          'RecurrenceFrequency',
          'CashflowPoint',
          'CategorySpend',
          'SyncBatch',
          'SyncOutboxEntry',
          'SyncPullResult',
          'SyncPushResult',
          'MonthActivity',
          'TransactionType',
        ],
      );

  static List<_isd.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iaic.Protocol() is _isd.DatabaseSerializationManager
        ? (_iaic.Protocol() as _isd.DatabaseSerializationManager)
              .getOwnTableDefinitions()
        : [],
    ..._iacc.Protocol() is _isd.DatabaseSerializationManager
        ? (_iacc.Protocol() as _isd.DatabaseSerializationManager)
              .getOwnTableDefinitions()
        : [],
  ];

  static List<_isd.TableDefinition> get _ownTableDefinitions => [
    _isd.TableDefinition(
      name: 'account',
      dartName: 'Account',
      schema: 'public',
      module: 'perch',
      columns: [
        _isd.ColumnDefinition(
          name: 'id',
          columnType: _isd.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isd.ColumnDefinition(
          name: 'createdAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isd.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isd.ColumnDefinition(
          name: 'deletedAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isd.ColumnDefinition(
          name: 'authUserId',
          columnType: _isd.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isd.ColumnDefinition(
          name: 'name',
          columnType: _isd.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isd.ColumnDefinition(
          name: 'type',
          columnType: _isd.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:AccountType',
        ),
        _isd.ColumnDefinition(
          name: 'currency',
          columnType: _isd.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isd.ColumnDefinition(
          name: 'openingBalanceMinor',
          columnType: _isd.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isd.ColumnDefinition(
          name: 'openingDate',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isd.ColumnDefinition(
          name: 'iconId',
          columnType: _isd.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isd.ColumnDefinition(
          name: 'colorIndex',
          columnType: _isd.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isd.ColumnDefinition(
          name: 'archived',
          columnType: _isd.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isd.IndexDefinition(
          indexName: 'account_user_idx',
          tableSpace: null,
          elements: [
            _isd.IndexElementDefinition(
              type: _isd.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isd.TableDefinition(
      name: 'budget',
      dartName: 'Budget',
      schema: 'public',
      module: 'perch',
      columns: [
        _isd.ColumnDefinition(
          name: 'id',
          columnType: _isd.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isd.ColumnDefinition(
          name: 'createdAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isd.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isd.ColumnDefinition(
          name: 'deletedAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isd.ColumnDefinition(
          name: 'authUserId',
          columnType: _isd.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isd.ColumnDefinition(
          name: 'categoryId',
          columnType: _isd.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isd.ColumnDefinition(
          name: 'amountMinor',
          columnType: _isd.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
      ],
      foreignKeys: [
        _isd.ForeignKeyDefinition(
          constraintName: 'budget_fk_0',
          columns: ['categoryId'],
          referenceTable: 'category',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isd.ForeignKeyAction.noAction,
          onDelete: _isd.ForeignKeyAction.cascade,
          matchType: null,
        ),
      ],
      indexes: [
        _isd.IndexDefinition(
          indexName: 'budget_user_category_idx',
          tableSpace: null,
          elements: [
            _isd.IndexElementDefinition(
              type: _isd.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
            _isd.IndexElementDefinition(
              type: _isd.IndexElementDefinitionType.column,
              definition: 'categoryId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isd.TableDefinition(
      name: 'category',
      dartName: 'Category',
      schema: 'public',
      module: 'perch',
      columns: [
        _isd.ColumnDefinition(
          name: 'id',
          columnType: _isd.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isd.ColumnDefinition(
          name: 'createdAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isd.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isd.ColumnDefinition(
          name: 'deletedAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isd.ColumnDefinition(
          name: 'authUserId',
          columnType: _isd.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isd.ColumnDefinition(
          name: 'name',
          columnType: _isd.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isd.ColumnDefinition(
          name: 'iconId',
          columnType: _isd.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isd.ColumnDefinition(
          name: 'kind',
          columnType: _isd.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:CategoryKind',
        ),
        _isd.ColumnDefinition(
          name: 'sortOrder',
          columnType: _isd.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isd.ColumnDefinition(
          name: 'archived',
          columnType: _isd.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isd.IndexDefinition(
          indexName: 'category_user_idx',
          tableSpace: null,
          elements: [
            _isd.IndexElementDefinition(
              type: _isd.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isd.TableDefinition(
      name: 'exchange_rate',
      dartName: 'ExchangeRate',
      schema: 'public',
      module: 'perch',
      columns: [
        _isd.ColumnDefinition(
          name: 'id',
          columnType: _isd.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isd.ColumnDefinition(
          name: 'createdAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isd.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isd.ColumnDefinition(
          name: 'deletedAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isd.ColumnDefinition(
          name: 'authUserId',
          columnType: _isd.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isd.ColumnDefinition(
          name: 'quoteCurrency',
          columnType: _isd.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isd.ColumnDefinition(
          name: 'rate',
          columnType: _isd.ColumnType.doublePrecision,
          isNullable: false,
          dartType: 'double',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isd.IndexDefinition(
          indexName: 'exchange_rate_user_quote_unique_idx',
          tableSpace: null,
          elements: [
            _isd.IndexElementDefinition(
              type: _isd.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
            _isd.IndexElementDefinition(
              type: _isd.IndexElementDefinitionType.column,
              definition: 'quoteCurrency',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isd.TableDefinition(
      name: 'money_transaction',
      dartName: 'MoneyTransaction',
      schema: 'public',
      module: 'perch',
      columns: [
        _isd.ColumnDefinition(
          name: 'id',
          columnType: _isd.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isd.ColumnDefinition(
          name: 'createdAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isd.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isd.ColumnDefinition(
          name: 'deletedAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isd.ColumnDefinition(
          name: 'authUserId',
          columnType: _isd.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isd.ColumnDefinition(
          name: 'accountId',
          columnType: _isd.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isd.ColumnDefinition(
          name: 'type',
          columnType: _isd.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:TransactionType',
        ),
        _isd.ColumnDefinition(
          name: 'amountMinor',
          columnType: _isd.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isd.ColumnDefinition(
          name: 'currency',
          columnType: _isd.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isd.ColumnDefinition(
          name: 'categoryId',
          columnType: _isd.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isd.ColumnDefinition(
          name: 'counterAccountId',
          columnType: _isd.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isd.ColumnDefinition(
          name: 'counterAmountMinor',
          columnType: _isd.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isd.ColumnDefinition(
          name: 'date',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isd.ColumnDefinition(
          name: 'note',
          columnType: _isd.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isd.ColumnDefinition(
          name: 'projectId',
          columnType: _isd.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isd.ColumnDefinition(
          name: 'recurringRuleId',
          columnType: _isd.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
      ],
      foreignKeys: [
        _isd.ForeignKeyDefinition(
          constraintName: 'money_transaction_fk_0',
          columns: ['accountId'],
          referenceTable: 'account',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isd.ForeignKeyAction.noAction,
          onDelete: _isd.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isd.ForeignKeyDefinition(
          constraintName: 'money_transaction_fk_1',
          columns: ['categoryId'],
          referenceTable: 'category',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isd.ForeignKeyAction.noAction,
          onDelete: _isd.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isd.ForeignKeyDefinition(
          constraintName: 'money_transaction_fk_2',
          columns: ['counterAccountId'],
          referenceTable: 'account',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isd.ForeignKeyAction.noAction,
          onDelete: _isd.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isd.ForeignKeyDefinition(
          constraintName: 'money_transaction_fk_3',
          columns: ['projectId'],
          referenceTable: 'project',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isd.ForeignKeyAction.noAction,
          onDelete: _isd.ForeignKeyAction.noAction,
          matchType: null,
        ),
        _isd.ForeignKeyDefinition(
          constraintName: 'money_transaction_fk_4',
          columns: ['recurringRuleId'],
          referenceTable: 'recurring_rule',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isd.ForeignKeyAction.noAction,
          onDelete: _isd.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isd.IndexDefinition(
          indexName: 'money_transaction_user_date_idx',
          tableSpace: null,
          elements: [
            _isd.IndexElementDefinition(
              type: _isd.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
            _isd.IndexElementDefinition(
              type: _isd.IndexElementDefinitionType.column,
              definition: 'date',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isd.IndexDefinition(
          indexName: 'money_transaction_account_idx',
          tableSpace: null,
          elements: [
            _isd.IndexElementDefinition(
              type: _isd.IndexElementDefinitionType.column,
              definition: 'accountId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isd.TableDefinition(
      name: 'project',
      dartName: 'Project',
      schema: 'public',
      module: 'perch',
      columns: [
        _isd.ColumnDefinition(
          name: 'id',
          columnType: _isd.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isd.ColumnDefinition(
          name: 'createdAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isd.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isd.ColumnDefinition(
          name: 'deletedAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isd.ColumnDefinition(
          name: 'authUserId',
          columnType: _isd.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isd.ColumnDefinition(
          name: 'name',
          columnType: _isd.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isd.ColumnDefinition(
          name: 'targetAmountMinor',
          columnType: _isd.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isd.ColumnDefinition(
          name: 'targetDate',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isd.ColumnDefinition(
          name: 'iconId',
          columnType: _isd.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isd.ColumnDefinition(
          name: 'note',
          columnType: _isd.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isd.ColumnDefinition(
          name: 'archived',
          columnType: _isd.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isd.IndexDefinition(
          indexName: 'project_user_idx',
          tableSpace: null,
          elements: [
            _isd.IndexElementDefinition(
              type: _isd.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isd.TableDefinition(
      name: 'project_contribution',
      dartName: 'ProjectContribution',
      schema: 'public',
      module: 'perch',
      columns: [
        _isd.ColumnDefinition(
          name: 'id',
          columnType: _isd.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isd.ColumnDefinition(
          name: 'createdAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isd.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isd.ColumnDefinition(
          name: 'deletedAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isd.ColumnDefinition(
          name: 'authUserId',
          columnType: _isd.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isd.ColumnDefinition(
          name: 'projectId',
          columnType: _isd.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isd.ColumnDefinition(
          name: 'amountMinor',
          columnType: _isd.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isd.ColumnDefinition(
          name: 'date',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isd.ColumnDefinition(
          name: 'note',
          columnType: _isd.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isd.ColumnDefinition(
          name: 'transactionId',
          columnType: _isd.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
      ],
      foreignKeys: [
        _isd.ForeignKeyDefinition(
          constraintName: 'project_contribution_fk_0',
          columns: ['projectId'],
          referenceTable: 'project',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isd.ForeignKeyAction.noAction,
          onDelete: _isd.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isd.ForeignKeyDefinition(
          constraintName: 'project_contribution_fk_1',
          columns: ['transactionId'],
          referenceTable: 'money_transaction',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isd.ForeignKeyAction.noAction,
          onDelete: _isd.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isd.IndexDefinition(
          indexName: 'project_contribution_user_idx',
          tableSpace: null,
          elements: [
            _isd.IndexElementDefinition(
              type: _isd.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isd.IndexDefinition(
          indexName: 'project_contribution_project_idx',
          tableSpace: null,
          elements: [
            _isd.IndexElementDefinition(
              type: _isd.IndexElementDefinitionType.column,
              definition: 'projectId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isd.TableDefinition(
      name: 'recurring_rule',
      dartName: 'RecurringRule',
      schema: 'public',
      module: 'perch',
      columns: [
        _isd.ColumnDefinition(
          name: 'id',
          columnType: _isd.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isd.ColumnDefinition(
          name: 'createdAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isd.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isd.ColumnDefinition(
          name: 'deletedAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isd.ColumnDefinition(
          name: 'authUserId',
          columnType: _isd.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isd.ColumnDefinition(
          name: 'accountId',
          columnType: _isd.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isd.ColumnDefinition(
          name: 'categoryId',
          columnType: _isd.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isd.ColumnDefinition(
          name: 'type',
          columnType: _isd.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:TransactionType',
        ),
        _isd.ColumnDefinition(
          name: 'amountMinor',
          columnType: _isd.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isd.ColumnDefinition(
          name: 'foreignAmountMinor',
          columnType: _isd.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isd.ColumnDefinition(
          name: 'foreignCurrency',
          columnType: _isd.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isd.ColumnDefinition(
          name: 'description',
          columnType: _isd.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isd.ColumnDefinition(
          name: 'frequency',
          columnType: _isd.ColumnType.text,
          isNullable: false,
          dartType: 'protocol:RecurrenceFrequency',
        ),
        _isd.ColumnDefinition(
          name: 'nextDueDate',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isd.ColumnDefinition(
          name: 'endDate',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isd.ColumnDefinition(
          name: 'autoPost',
          columnType: _isd.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isd.ColumnDefinition(
          name: 'active',
          columnType: _isd.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
      ],
      foreignKeys: [
        _isd.ForeignKeyDefinition(
          constraintName: 'recurring_rule_fk_0',
          columns: ['accountId'],
          referenceTable: 'account',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isd.ForeignKeyAction.noAction,
          onDelete: _isd.ForeignKeyAction.cascade,
          matchType: null,
        ),
        _isd.ForeignKeyDefinition(
          constraintName: 'recurring_rule_fk_1',
          columns: ['categoryId'],
          referenceTable: 'category',
          referenceTableSchema: 'public',
          referenceColumns: ['id'],
          onUpdate: _isd.ForeignKeyAction.noAction,
          onDelete: _isd.ForeignKeyAction.noAction,
          matchType: null,
        ),
      ],
      indexes: [
        _isd.IndexDefinition(
          indexName: 'recurring_rule_user_idx',
          tableSpace: null,
          elements: [
            _isd.IndexElementDefinition(
              type: _isd.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isd.IndexDefinition(
          indexName: 'recurring_rule_due_idx',
          tableSpace: null,
          elements: [
            _isd.IndexElementDefinition(
              type: _isd.IndexElementDefinitionType.column,
              definition: 'nextDueDate',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isd.TableDefinition(
      name: 'sync_outbox',
      dartName: 'SyncOutboxEntry',
      schema: 'public',
      module: 'perch',
      columns: [
        _isd.ColumnDefinition(
          name: 'id',
          columnType: _isd.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isd.ColumnDefinition(
          name: 'syncTable',
          columnType: _isd.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isd.ColumnDefinition(
          name: 'rowId',
          columnType: _isd.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue',
        ),
        _isd.ColumnDefinition(
          name: 'queuedAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isd.IndexDefinition(
          indexName: 'sync_outbox_row_idx',
          tableSpace: null,
          elements: [
            _isd.IndexElementDefinition(
              type: _isd.IndexElementDefinitionType.column,
              definition: 'syncTable',
            ),
            _isd.IndexElementDefinition(
              type: _isd.IndexElementDefinitionType.column,
              definition: 'rowId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isd.TableDefinition(
      name: 'user_settings',
      dartName: 'UserSettings',
      schema: 'public',
      module: 'perch',
      columns: [
        _isd.ColumnDefinition(
          name: 'id',
          columnType: _isd.ColumnType.uuid,
          isNullable: false,
          dartType: 'UuidValue?',
          columnDefault: 'random_v7',
        ),
        _isd.ColumnDefinition(
          name: 'createdAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isd.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
          columnDefault: 'now',
        ),
        _isd.ColumnDefinition(
          name: 'deletedAt',
          columnType: _isd.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
        _isd.ColumnDefinition(
          name: 'authUserId',
          columnType: _isd.ColumnType.uuid,
          isNullable: true,
          dartType: 'UuidValue?',
        ),
        _isd.ColumnDefinition(
          name: 'displayName',
          columnType: _isd.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isd.ColumnDefinition(
          name: 'baseCurrency',
          columnType: _isd.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isd.IndexDefinition(
          indexName: 'user_settings_auth_user_unique_idx',
          tableSpace: null,
          elements: [
            _isd.IndexElementDefinition(
              type: _isd.IndexElementDefinitionType.column,
              definition: 'authUserId',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _iz2jf14v.Account) {
      return _iz2jf14v.Account.fromJson(data) as T;
    }
    if (t == _iguutq5v.AccountType) {
      return _iguutq5v.AccountType.fromJson(data) as T;
    }
    if (t == _iqis03ny.AdminUserInfo) {
      return _iqis03ny.AdminUserInfo.fromJson(data) as T;
    }
    if (t == _idtyoogy.Budget) {
      return _idtyoogy.Budget.fromJson(data) as T;
    }
    if (t == _iwxpkdmg.Category) {
      return _iwxpkdmg.Category.fromJson(data) as T;
    }
    if (t == _il77500d.Project) {
      return _il77500d.Project.fromJson(data) as T;
    }
    if (t == _igr7dy5i.ProjectContribution) {
      return _igr7dy5i.ProjectContribution.fromJson(data) as T;
    }
    if (t == _ivtg71qe.RecurringRule) {
      return _ivtg71qe.RecurringRule.fromJson(data) as T;
    }
    if (t == _i4ehb2gx.ExchangeRate) {
      return _i4ehb2gx.ExchangeRate.fromJson(data) as T;
    }
    if (t == _i99f9doz.UserSettings) {
      return _i99f9doz.UserSettings.fromJson(data) as T;
    }
    if (t == _i5dav7qh.MoneyTransaction) {
      return _i5dav7qh.MoneyTransaction.fromJson(data) as T;
    }
    if (t == _izgnc5au.Base) {
      return _izgnc5au.Base.fromJson(data) as T;
    }
    if (t == _iypkvirz.PerchException) {
      return _iypkvirz.PerchException.fromJson(data) as T;
    }
    if (t == _ivfrzjsz.CategoryKind) {
      return _ivfrzjsz.CategoryKind.fromJson(data) as T;
    }
    if (t == _iw8mhnol.CategoryUsage) {
      return _iw8mhnol.CategoryUsage.fromJson(data) as T;
    }
    if (t == _ikdftuhb.AccountWithBalance) {
      return _ikdftuhb.AccountWithBalance.fromJson(data) as T;
    }
    if (t == _im2l3ygq.BudgetStatus) {
      return _im2l3ygq.BudgetStatus.fromJson(data) as T;
    }
    if (t == _imo48aci.CurrencyTotal) {
      return _imo48aci.CurrencyTotal.fromJson(data) as T;
    }
    if (t == _i3wz8gxu.DashboardSummary) {
      return _i3wz8gxu.DashboardSummary.fromJson(data) as T;
    }
    if (t == _iazeflic.ProjectWithProgress) {
      return _iazeflic.ProjectWithProgress.fromJson(data) as T;
    }
    if (t == _ili04y6g.RecurrenceFrequency) {
      return _ili04y6g.RecurrenceFrequency.fromJson(data) as T;
    }
    if (t == _i5vz5bz6.CashflowPoint) {
      return _i5vz5bz6.CashflowPoint.fromJson(data) as T;
    }
    if (t == _izbql8ug.CategorySpend) {
      return _izbql8ug.CategorySpend.fromJson(data) as T;
    }
    if (t == _ibfcfzhj.SyncBatch) {
      return _ibfcfzhj.SyncBatch.fromJson(data) as T;
    }
    if (t == _ikzi06kl.SyncOutboxEntry) {
      return _ikzi06kl.SyncOutboxEntry.fromJson(data) as T;
    }
    if (t == _iwcjgezj.SyncPullResult) {
      return _iwcjgezj.SyncPullResult.fromJson(data) as T;
    }
    if (t == _i4jawf6o.SyncPushResult) {
      return _i4jawf6o.SyncPushResult.fromJson(data) as T;
    }
    if (t == _i4w5gohu.MonthActivity) {
      return _i4w5gohu.MonthActivity.fromJson(data) as T;
    }
    if (t == _ijg0uxum.TransactionType) {
      return _ijg0uxum.TransactionType.fromJson(data) as T;
    }
    if (t == _isc.getType<_iz2jf14v.Account?>()) {
      return (data != null ? _iz2jf14v.Account.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iguutq5v.AccountType?>()) {
      return (data != null ? _iguutq5v.AccountType.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iqis03ny.AdminUserInfo?>()) {
      return (data != null ? _iqis03ny.AdminUserInfo.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_idtyoogy.Budget?>()) {
      return (data != null ? _idtyoogy.Budget.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iwxpkdmg.Category?>()) {
      return (data != null ? _iwxpkdmg.Category.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_il77500d.Project?>()) {
      return (data != null ? _il77500d.Project.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_igr7dy5i.ProjectContribution?>()) {
      return (data != null
              ? _igr7dy5i.ProjectContribution.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ivtg71qe.RecurringRule?>()) {
      return (data != null ? _ivtg71qe.RecurringRule.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4ehb2gx.ExchangeRate?>()) {
      return (data != null ? _i4ehb2gx.ExchangeRate.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i99f9doz.UserSettings?>()) {
      return (data != null ? _i99f9doz.UserSettings.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5dav7qh.MoneyTransaction?>()) {
      return (data != null ? _i5dav7qh.MoneyTransaction.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izgnc5au.Base?>()) {
      return (data != null ? _izgnc5au.Base.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iypkvirz.PerchException?>()) {
      return (data != null ? _iypkvirz.PerchException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ivfrzjsz.CategoryKind?>()) {
      return (data != null ? _ivfrzjsz.CategoryKind.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iw8mhnol.CategoryUsage?>()) {
      return (data != null ? _iw8mhnol.CategoryUsage.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ikdftuhb.AccountWithBalance?>()) {
      return (data != null ? _ikdftuhb.AccountWithBalance.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_im2l3ygq.BudgetStatus?>()) {
      return (data != null ? _im2l3ygq.BudgetStatus.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_imo48aci.CurrencyTotal?>()) {
      return (data != null ? _imo48aci.CurrencyTotal.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i3wz8gxu.DashboardSummary?>()) {
      return (data != null ? _i3wz8gxu.DashboardSummary.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iazeflic.ProjectWithProgress?>()) {
      return (data != null
              ? _iazeflic.ProjectWithProgress.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ili04y6g.RecurrenceFrequency?>()) {
      return (data != null
              ? _ili04y6g.RecurrenceFrequency.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_i5vz5bz6.CashflowPoint?>()) {
      return (data != null ? _i5vz5bz6.CashflowPoint.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_izbql8ug.CategorySpend?>()) {
      return (data != null ? _izbql8ug.CategorySpend.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ibfcfzhj.SyncBatch?>()) {
      return (data != null ? _ibfcfzhj.SyncBatch.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ikzi06kl.SyncOutboxEntry?>()) {
      return (data != null ? _ikzi06kl.SyncOutboxEntry.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iwcjgezj.SyncPullResult?>()) {
      return (data != null ? _iwcjgezj.SyncPullResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4jawf6o.SyncPushResult?>()) {
      return (data != null ? _i4jawf6o.SyncPushResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i4w5gohu.MonthActivity?>()) {
      return (data != null ? _i4w5gohu.MonthActivity.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ijg0uxum.TransactionType?>()) {
      return (data != null ? _ijg0uxum.TransactionType.fromJson(data) : null)
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _isc.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_imo48aci.CurrencyTotal>) {
      return (data as List)
              .map((e) => deserialize<_imo48aci.CurrencyTotal>(e))
              .toList()
          as T;
    }
    if (t == List<_ikdftuhb.AccountWithBalance>) {
      return (data as List)
              .map((e) => deserialize<_ikdftuhb.AccountWithBalance>(e))
              .toList()
          as T;
    }
    if (t == List<_im2l3ygq.BudgetStatus>) {
      return (data as List)
              .map((e) => deserialize<_im2l3ygq.BudgetStatus>(e))
              .toList()
          as T;
    }
    if (t == List<_ivtg71qe.RecurringRule>) {
      return (data as List)
              .map((e) => deserialize<_ivtg71qe.RecurringRule>(e))
              .toList()
          as T;
    }
    if (t == List<_i5dav7qh.MoneyTransaction>) {
      return (data as List)
              .map((e) => deserialize<_i5dav7qh.MoneyTransaction>(e))
              .toList()
          as T;
    }
    if (t == List<_i99f9doz.UserSettings>) {
      return (data as List)
              .map((e) => deserialize<_i99f9doz.UserSettings>(e))
              .toList()
          as T;
    }
    if (t == List<_i4ehb2gx.ExchangeRate>) {
      return (data as List)
              .map((e) => deserialize<_i4ehb2gx.ExchangeRate>(e))
              .toList()
          as T;
    }
    if (t == List<_iz2jf14v.Account>) {
      return (data as List)
              .map((e) => deserialize<_iz2jf14v.Account>(e))
              .toList()
          as T;
    }
    if (t == List<_iwxpkdmg.Category>) {
      return (data as List)
              .map((e) => deserialize<_iwxpkdmg.Category>(e))
              .toList()
          as T;
    }
    if (t == List<_il77500d.Project>) {
      return (data as List)
              .map((e) => deserialize<_il77500d.Project>(e))
              .toList()
          as T;
    }
    if (t == List<_idtyoogy.Budget>) {
      return (data as List)
              .map((e) => deserialize<_idtyoogy.Budget>(e))
              .toList()
          as T;
    }
    if (t == List<_igr7dy5i.ProjectContribution>) {
      return (data as List)
              .map((e) => deserialize<_igr7dy5i.ProjectContribution>(e))
              .toList()
          as T;
    }
    if (t == List<_ij46lpd9.AccountWithBalance>) {
      return (data as List)
              .map((e) => deserialize<_ij46lpd9.AccountWithBalance>(e))
              .toList()
          as T;
    }
    if (t == List<_imihv8ef.AdminUserInfo>) {
      return (data as List)
              .map((e) => deserialize<_imihv8ef.AdminUserInfo>(e))
              .toList()
          as T;
    }
    if (t == List<_i321ptpc.BudgetStatus>) {
      return (data as List)
              .map((e) => deserialize<_i321ptpc.BudgetStatus>(e))
              .toList()
          as T;
    }
    if (t == List<_ilroo6w0.Category>) {
      return (data as List)
              .map((e) => deserialize<_ilroo6w0.Category>(e))
              .toList()
          as T;
    }
    if (t == List<_isc.UuidValue>) {
      return (data as List).map((e) => deserialize<_isc.UuidValue>(e)).toList()
          as T;
    }
    if (t == List<_igpg52gz.ProjectWithProgress>) {
      return (data as List)
              .map((e) => deserialize<_igpg52gz.ProjectWithProgress>(e))
              .toList()
          as T;
    }
    if (t == List<_ixi3tk7o.ProjectContribution>) {
      return (data as List)
              .map((e) => deserialize<_ixi3tk7o.ProjectContribution>(e))
              .toList()
          as T;
    }
    if (t == List<_iihh8wpp.RecurringRule>) {
      return (data as List)
              .map((e) => deserialize<_iihh8wpp.RecurringRule>(e))
              .toList()
          as T;
    }
    if (t == List<_iquho5ko.ExchangeRate>) {
      return (data as List)
              .map((e) => deserialize<_iquho5ko.ExchangeRate>(e))
              .toList()
          as T;
    }
    if (t == List<_ipor95de.CategorySpend>) {
      return (data as List)
              .map((e) => deserialize<_ipor95de.CategorySpend>(e))
              .toList()
          as T;
    }
    if (t == List<_i172kdk4.CashflowPoint>) {
      return (data as List)
              .map((e) => deserialize<_i172kdk4.CashflowPoint>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _iz2jf14v.Account => 'Account',
      _iguutq5v.AccountType => 'AccountType',
      _iqis03ny.AdminUserInfo => 'AdminUserInfo',
      _idtyoogy.Budget => 'Budget',
      _iwxpkdmg.Category => 'Category',
      _il77500d.Project => 'Project',
      _igr7dy5i.ProjectContribution => 'ProjectContribution',
      _ivtg71qe.RecurringRule => 'RecurringRule',
      _i4ehb2gx.ExchangeRate => 'ExchangeRate',
      _i99f9doz.UserSettings => 'UserSettings',
      _i5dav7qh.MoneyTransaction => 'MoneyTransaction',
      _izgnc5au.Base => 'Base',
      _iypkvirz.PerchException => 'PerchException',
      _ivfrzjsz.CategoryKind => 'CategoryKind',
      _iw8mhnol.CategoryUsage => 'CategoryUsage',
      _ikdftuhb.AccountWithBalance => 'AccountWithBalance',
      _im2l3ygq.BudgetStatus => 'BudgetStatus',
      _imo48aci.CurrencyTotal => 'CurrencyTotal',
      _i3wz8gxu.DashboardSummary => 'DashboardSummary',
      _iazeflic.ProjectWithProgress => 'ProjectWithProgress',
      _ili04y6g.RecurrenceFrequency => 'RecurrenceFrequency',
      _i5vz5bz6.CashflowPoint => 'CashflowPoint',
      _izbql8ug.CategorySpend => 'CategorySpend',
      _ibfcfzhj.SyncBatch => 'SyncBatch',
      _ikzi06kl.SyncOutboxEntry => 'SyncOutboxEntry',
      _iwcjgezj.SyncPullResult => 'SyncPullResult',
      _i4jawf6o.SyncPushResult => 'SyncPushResult',
      _i4w5gohu.MonthActivity => 'MonthActivity',
      _ijg0uxum.TransactionType => 'TransactionType',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('perch.', '');
    }

    switch (data) {
      case _iz2jf14v.Account():
        return 'Account';
      case _iguutq5v.AccountType():
        return 'AccountType';
      case _iqis03ny.AdminUserInfo():
        return 'AdminUserInfo';
      case _idtyoogy.Budget():
        return 'Budget';
      case _iwxpkdmg.Category():
        return 'Category';
      case _il77500d.Project():
        return 'Project';
      case _igr7dy5i.ProjectContribution():
        return 'ProjectContribution';
      case _ivtg71qe.RecurringRule():
        return 'RecurringRule';
      case _i4ehb2gx.ExchangeRate():
        return 'ExchangeRate';
      case _i99f9doz.UserSettings():
        return 'UserSettings';
      case _i5dav7qh.MoneyTransaction():
        return 'MoneyTransaction';
      case _izgnc5au.Base():
        return 'Base';
      case _iypkvirz.PerchException():
        return 'PerchException';
      case _ivfrzjsz.CategoryKind():
        return 'CategoryKind';
      case _iw8mhnol.CategoryUsage():
        return 'CategoryUsage';
      case _ikdftuhb.AccountWithBalance():
        return 'AccountWithBalance';
      case _im2l3ygq.BudgetStatus():
        return 'BudgetStatus';
      case _imo48aci.CurrencyTotal():
        return 'CurrencyTotal';
      case _i3wz8gxu.DashboardSummary():
        return 'DashboardSummary';
      case _iazeflic.ProjectWithProgress():
        return 'ProjectWithProgress';
      case _ili04y6g.RecurrenceFrequency():
        return 'RecurrenceFrequency';
      case _i5vz5bz6.CashflowPoint():
        return 'CashflowPoint';
      case _izbql8ug.CategorySpend():
        return 'CategorySpend';
      case _ibfcfzhj.SyncBatch():
        return 'SyncBatch';
      case _ikzi06kl.SyncOutboxEntry():
        return 'SyncOutboxEntry';
      case _iwcjgezj.SyncPullResult():
        return 'SyncPullResult';
      case _i4jawf6o.SyncPushResult():
        return 'SyncPushResult';
      case _i4w5gohu.MonthActivity():
        return 'MonthActivity';
      case _ijg0uxum.TransactionType():
        return 'TransactionType';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Account') {
      return deserialize<_iz2jf14v.Account>(data['data']);
    }
    if (dataClassName == 'AccountType') {
      return deserialize<_iguutq5v.AccountType>(data['data']);
    }
    if (dataClassName == 'AdminUserInfo') {
      return deserialize<_iqis03ny.AdminUserInfo>(data['data']);
    }
    if (dataClassName == 'Budget') {
      return deserialize<_idtyoogy.Budget>(data['data']);
    }
    if (dataClassName == 'Category') {
      return deserialize<_iwxpkdmg.Category>(data['data']);
    }
    if (dataClassName == 'Project') {
      return deserialize<_il77500d.Project>(data['data']);
    }
    if (dataClassName == 'ProjectContribution') {
      return deserialize<_igr7dy5i.ProjectContribution>(data['data']);
    }
    if (dataClassName == 'RecurringRule') {
      return deserialize<_ivtg71qe.RecurringRule>(data['data']);
    }
    if (dataClassName == 'ExchangeRate') {
      return deserialize<_i4ehb2gx.ExchangeRate>(data['data']);
    }
    if (dataClassName == 'UserSettings') {
      return deserialize<_i99f9doz.UserSettings>(data['data']);
    }
    if (dataClassName == 'MoneyTransaction') {
      return deserialize<_i5dav7qh.MoneyTransaction>(data['data']);
    }
    if (dataClassName == 'Base') {
      return deserialize<_izgnc5au.Base>(data['data']);
    }
    if (dataClassName == 'PerchException') {
      return deserialize<_iypkvirz.PerchException>(data['data']);
    }
    if (dataClassName == 'CategoryKind') {
      return deserialize<_ivfrzjsz.CategoryKind>(data['data']);
    }
    if (dataClassName == 'CategoryUsage') {
      return deserialize<_iw8mhnol.CategoryUsage>(data['data']);
    }
    if (dataClassName == 'AccountWithBalance') {
      return deserialize<_ikdftuhb.AccountWithBalance>(data['data']);
    }
    if (dataClassName == 'BudgetStatus') {
      return deserialize<_im2l3ygq.BudgetStatus>(data['data']);
    }
    if (dataClassName == 'CurrencyTotal') {
      return deserialize<_imo48aci.CurrencyTotal>(data['data']);
    }
    if (dataClassName == 'DashboardSummary') {
      return deserialize<_i3wz8gxu.DashboardSummary>(data['data']);
    }
    if (dataClassName == 'ProjectWithProgress') {
      return deserialize<_iazeflic.ProjectWithProgress>(data['data']);
    }
    if (dataClassName == 'RecurrenceFrequency') {
      return deserialize<_ili04y6g.RecurrenceFrequency>(data['data']);
    }
    if (dataClassName == 'CashflowPoint') {
      return deserialize<_i5vz5bz6.CashflowPoint>(data['data']);
    }
    if (dataClassName == 'CategorySpend') {
      return deserialize<_izbql8ug.CategorySpend>(data['data']);
    }
    if (dataClassName == 'SyncBatch') {
      return deserialize<_ibfcfzhj.SyncBatch>(data['data']);
    }
    if (dataClassName == 'SyncOutboxEntry') {
      return deserialize<_ikzi06kl.SyncOutboxEntry>(data['data']);
    }
    if (dataClassName == 'SyncPullResult') {
      return deserialize<_iwcjgezj.SyncPullResult>(data['data']);
    }
    if (dataClassName == 'SyncPushResult') {
      return deserialize<_i4jawf6o.SyncPushResult>(data['data']);
    }
    if (dataClassName == 'MonthActivity') {
      return deserialize<_i4w5gohu.MonthActivity>(data['data']);
    }
    if (dataClassName == 'TransactionType') {
      return deserialize<_ijg0uxum.TransactionType>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('perch', this);
    _iacc.Protocol().registerHostProtocol('perch', this);
  }

  @override
  _isd.Table? getTableForType(Type t) {
    {
      var protocol = _iaic.Protocol();
      var table = protocol is _isd.DatabaseSerializationManager
          ? (protocol as _isd.DatabaseSerializationManager).getTableForType(t)
          : null;
      if (table != null) {
        return table;
      }
    }
    {
      var protocol = _iacc.Protocol();
      var table = protocol is _isd.DatabaseSerializationManager
          ? (protocol as _isd.DatabaseSerializationManager).getTableForType(t)
          : null;
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _iz2jf14v.Account:
        return _iz2jf14v.Account.t;
      case _idtyoogy.Budget:
        return _idtyoogy.Budget.t;
      case _iwxpkdmg.Category:
        return _iwxpkdmg.Category.t;
      case _il77500d.Project:
        return _il77500d.Project.t;
      case _igr7dy5i.ProjectContribution:
        return _igr7dy5i.ProjectContribution.t;
      case _ivtg71qe.RecurringRule:
        return _ivtg71qe.RecurringRule.t;
      case _i4ehb2gx.ExchangeRate:
        return _i4ehb2gx.ExchangeRate.t;
      case _i99f9doz.UserSettings:
        return _i99f9doz.UserSettings.t;
      case _i5dav7qh.MoneyTransaction:
        return _i5dav7qh.MoneyTransaction.t;
      case _ikzi06kl.SyncOutboxEntry:
        return _ikzi06kl.SyncOutboxEntry.t;
    }
    return null;
  }

  @override
  List<_isd.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isd.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

  @override
  String getModuleName() => 'perch';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
