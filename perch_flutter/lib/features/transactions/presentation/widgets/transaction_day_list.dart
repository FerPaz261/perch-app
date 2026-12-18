import 'package:material_ui/material_ui.dart';
import 'package:perch_client/perch_client.dart'
    hide
        AccountRepository,
        BudgetRepository,
        CategoryRepository,
        ProjectRepository;

import '../../../../core/l10n/l10n.dart';
import '../../../../core/privacy/privacy_cubit.dart';
import '../../../../core/theme/perch_ink.dart';
import '../../../../core/theme/tokens.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/dates.dart';
import '../../../../core/widgets/app_icons.dart';
import '../../../../core/widgets/ledger_row.dart';
import '../../../../core/widgets/money_text.dart';
import '../cubit/activity_state.dart';

/// A month's entries grouped by day: a plain day header with the day's net
/// movement, followed by flat ledger rows on `surface`. Day headers stick
/// while scrolling and show a bottom hairline only when pinned over rows.
/// Shared by the Activity tab and account detail view.
class TransactionDayList extends StatelessWidget {
  const TransactionDayList({
    super.key,
    required this.state,
    required this.onEntryTap,
    this.header,
  });

  final ActivityLoaded state;
  final ValueChanged<MoneyTransaction> onEntryTap;

  /// Optional widget scrolled with the list, above the first day.
  final Widget? header;

  @override
  Widget build(BuildContext context) {
    final header = this.header;
    // Scale header height with system text scale so large fonts never clip.
    final headerExtent =
        MediaQuery.textScalerOf(context).scale(20) +
        PerchSpace.md +
        PerchSpace.sm;
    return CustomScrollView(
      // Pull-to-refresh needs a scrollable even when content is short.
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        if (header != null) SliverToBoxAdapter(child: header),
        for (final group in state.dayGroups)
          SliverMainAxisGroup(
            slivers: [
              SliverPersistentHeader(
                pinned: true,
                delegate: _DayHeaderDelegate(
                  group: group,
                  baseCurrency: state.baseCurrency,
                  extent: headerExtent,
                ),
              ),
              SliverList.list(
                children: [
                  for (final tx in group.entries)
                    TransactionTile(
                      transaction: tx,
                      category: tx.categoryId == null
                          ? null
                          : state.categoriesById[tx.categoryId],
                      account: state.accountsById[tx.accountId],
                      counterAccount: tx.counterAccountId == null
                          ? null
                          : state.accountsById[tx.counterAccountId],
                      onTap: () => onEntryTap(tx),
                    ),
                ],
              ),
            ],
          ),
        const SliverToBoxAdapter(
          child: SizedBox(height: PerchSpace.fabClearance),
        ),
      ],
    );
  }
}

class _DayHeaderDelegate extends SliverPersistentHeaderDelegate {
  _DayHeaderDelegate({
    required this.group,
    required this.baseCurrency,
    required this.extent,
  });

  final DayGroup group;
  final String baseCurrency;
  final double extent;

  @override
  double get minExtent => extent;

  @override
  double get maxExtent => extent;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    final ink = PerchInk.of(context);
    final margin = PerchSpace.marginOf(context);
    final pinned = overlapsContent || shrinkOffset > 0;
    // `surface` matches the page background so the pinned header obscures
    // scrolling rows cleanly without reading as a shaded band. SizedBox
    // pins the child height to `extent` so paintExtent matches layoutExtent.
    return SizedBox(
      height: extent,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: scheme.surface,
          border: Border(
            bottom: pinned ? ink.hairlineSide : BorderSide.none,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.fromLTRB(margin, PerchSpace.md, margin, 0),
          child: Semantics(
            header: true,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    Dates.dayHeader(context, group.day),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.labelLarge?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
                if (group.netBaseMinor != 0)
                  MoneyText(
                    group.netBaseMinor,
                    baseCurrency,
                    signed: true,
                    muted: true,
                    style: text.labelLarge,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(_DayHeaderDelegate old) =>
      old.group != group ||
      old.baseCurrency != baseCurrency ||
      old.extent != extent;
}

/// One ledger row: category icon in a tinted circle, note/category title,
/// account subtitle, type-colored amount. Shared by Activity, account
/// detail, and Home's recent entries.
class TransactionTile extends StatelessWidget {
  const TransactionTile({
    super.key,
    required this.transaction,
    required this.onTap,
    this.category,
    this.account,
    this.counterAccount,
  });

  final MoneyTransaction transaction;
  final VoidCallback onTap;
  final Category? category;
  final Account? account;
  final Account? counterAccount;

  @override
  Widget build(BuildContext context) {
    final tx = transaction;
    final scheme = Theme.of(context).colorScheme;
    final category = this.category;
    final account = this.account;
    final counter = counterAccount;

    final (IconData icon, Color circle, Color onCircle) = switch (tx.type) {
      TransactionType.transfer => (
        Icons.swap_horiz,
        AppColors.transfer(context).colorContainer,
        AppColors.transfer(context).onColorContainer,
      ),
      TransactionType.income => (
        category == null ? Icons.south_west : AppIcons.of(category.iconId),
        scheme.tertiaryContainer,
        scheme.onTertiaryContainer,
      ),
      TransactionType.expense => (
        category == null
            ? Icons.category_outlined
            : AppIcons.of(category.iconId),
        scheme.surfaceContainerHighest,
        scheme.onSurfaceVariant,
      ),
    };

    final l10n = context.l10n;
    final typeLabel = switch (tx.type) {
      TransactionType.income => l10n.typeIncome,
      TransactionType.expense => l10n.typeExpense,
      TransactionType.transfer => l10n.typeTransfer,
    };
    final title = tx.note ?? category?.name ?? typeLabel;
    final subtitle = tx.type == TransactionType.transfer
        ? '${account?.name ?? ''} → ${counter?.name ?? ''}'
        : [
            if (tx.note != null && category != null) category.name,
            account?.name ?? '',
          ].join(' · ');

    return LedgerRow(
      onTap: onTap,
      leading: LedgerAvatar(
        icon: icon,
        background: circle,
        foreground: onCircle,
      ),
      title: title,
      meta: subtitle,
      trailing: MoneyText(tx.amountMinor, tx.currency, type: tx.type),
      subTrailing:
          tx.type == TransactionType.transfer &&
              tx.counterAmountMinor != null &&
              counter != null
          ? Text(
              '→ ${formatMoneyIn(context, tx.counterAmountMinor!, counter.currency)}',
              style: TextStyle(color: AppColors.transfer(context).color),
            )
          : null,
    );
  }
}
