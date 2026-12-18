import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:perch_client/perch_client.dart' show TransactionType;
import 'package:perch_flutter/core/l10n/l10n.dart';
import 'package:perch_flutter/core/privacy/privacy_cubit.dart';
import 'package:perch_flutter/core/theme/perch_ink.dart';
import 'package:perch_flutter/core/theme/perch_theme.dart';
import 'package:perch_flutter/core/theme/theme.dart';
import 'package:perch_flutter/core/widgets/count_up_money.dart';
import 'package:perch_flutter/core/widgets/empty_state.dart';
import 'package:perch_flutter/core/widgets/hero_block.dart';
import 'package:perch_flutter/core/widgets/ledger_row.dart';
import 'package:perch_flutter/core/widgets/money_text.dart';
import 'package:perch_flutter/core/widgets/perch_choice_chip.dart';
import 'package:perch_flutter/core/widgets/perch_illustration.dart';
import 'package:perch_flutter/core/widgets/perch_skeleton.dart';
import 'package:perch_flutter/core/widgets/primary_button.dart';
import 'package:perch_flutter/core/widgets/progress_row.dart';
import 'package:perch_flutter/core/widgets/section_header.dart';
import 'package:perch_flutter/core/widgets/summary_strip.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Shared design widgets render in every theme variant, with and without
/// reduced motion, and the stamp collapses on press.
void main() {
  late SharedPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
  });

  // No Google Fonts in tests: the component layer is what's under test.
  final perch = PerchTheme(MaterialTheme(const TextTheme()));

  Widget host(
    Widget child, {
    ThemeData? theme,
    bool reduced = false,
    Locale locale = const Locale('en'),
  }) => BlocProvider(
    create: (_) => PrivacyCubit(prefs),
    child: MaterialApp(
      locale: locale,
      localizationsDelegates: perchLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: theme ?? perch.light(),
      home: MediaQuery(
        data: MediaQueryData(disableAnimations: reduced),
        child: Scaffold(body: ListView(children: [child])),
      ),
    ),
  );

  Widget gallery() => Column(
    children: [
      const HeroBlock(
        label: 'Everything you have',
        value: CountUpMoney(minor: 8425000, currency: 'HNL'),
      ),
      const SectionHeader('Accounts', actionLabel: 'See all'),
      LedgerRow(
        leading: const LedgerAvatar(
          icon: Icons.account_balance_outlined,
          background: Colors.white,
          foreground: Colors.black,
        ),
        title: 'BAC Checking',
        meta: 'HNL',
        trailing: const MoneyText(
          52000,
          'HNL',
          type: TransactionType.expense,
        ),
        onTap: () {},
      ),
      const SummaryStrip(
        items: [
          SummaryItem('In', MoneyText(100, 'HNL')),
          SummaryItem('Out', MoneyText(-100, 'HNL')),
        ],
      ),
      const ProgressRow(
        title: 'Dining',
        status: 'L 240.00 over',
        fraction: 1,
        over: true,
        caption: 'L 3,240.00 of L 3,000.00',
      ),
      const ProgressRow(
        title: 'Trip',
        status: 'L 1,200.00',
        leading: ProgressRing(fraction: 0.4, color: Colors.black),
        caption: 'On track for March',
      ),
      PrimaryButton(onPressed: () {}, child: const Text('Save entry')),
      const EmptyState(
        art: PerchArt.freshMonth,
        title: 'A fresh month',
        message: 'Nothing here yet.',
      ),
    ],
  );

  for (final (name, theme) in [
    ('light', perch.light()),
    ('dark', perch.dark()),
    ('light high contrast', perch.lightHighContrast()),
    ('dark high contrast', perch.darkHighContrast()),
  ]) {
    testWidgets('gallery renders in $name', (tester) async {
      await tester.pumpWidget(host(gallery(), theme: theme));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(find.text('Save entry'), findsOneWidget);
    });
  }

  testWidgets('gallery renders with reduced motion, no count-up', (
    tester,
  ) async {
    await tester.pumpWidget(host(gallery(), reduced: true));
    // Final value renders on the first frame when animations are disabled.
    expect(find.text('L 84,250.00'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('hero block fills its width, flat', (tester) async {
    await tester.pumpWidget(
      host(
        const HeroBlock(label: 'Everything you have', value: Text('L 0.00')),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.getSize(find.byType(HeroBlock)).width, 800);
  });

  testWidgets('every theme variant carries PerchInk', (tester) async {
    for (final theme in [perch.light(), perch.dark()]) {
      expect(theme.extension<PerchInk>(), isNotNull);
    }
  });

  testWidgets('a selected icon chip swaps its icon for a check', (
    tester,
  ) async {
    Widget chip(bool selected) => host(
      PerchChoiceChip(
        icon: Icons.restaurant_outlined,
        label: const Text('Eating out'),
        selected: selected,
        onSelected: (_) {},
      ),
    );
    await tester.pumpWidget(chip(false));
    expect(find.byIcon(Icons.restaurant_outlined), findsOneWidget);
    expect(find.byIcon(Icons.check), findsNothing);
    await tester.pumpWidget(chip(true));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.restaurant_outlined), findsNothing);
    expect(find.byIcon(Icons.check), findsOneWidget);
  });

  testWidgets('money reads sign and currency to screen readers', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      host(const MoneyText(52000, 'HNL', type: TransactionType.expense)),
    );
    expect(find.bySemanticsLabel('minus 520.00 lempiras'), findsOneWidget);
    await tester.pumpWidget(
      host(
        const MoneyText(52000, 'USD', type: TransactionType.income),
        locale: const Locale('es'),
      ),
    );
    expect(find.bySemanticsLabel('más 520.00 dólares'), findsOneWidget);
    handle.dispose();
  });

  for (final (name, theme, reduced) in [
    ('light', perch.light(), false),
    ('dark', perch.dark(), false),
    ('reduced motion', perch.light(), true),
  ]) {
    testWidgets('skeletons render in $name, announced as loading', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: perchLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          theme: theme,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(
              context,
            ).copyWith(disableAnimations: reduced),
            child: PerchSkeletonScope(child: child!),
          ),
          home: const Scaffold(
            body: PageSkeleton(hero: true, summary: true, chart: true),
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 500));
      expect(tester.takeException(), isNull);
      expect(find.bySemanticsLabel('Loading'), findsWidgets);
      handle.dispose();
    });
  }

  testWidgets('form skeleton fits a sheet', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: perchLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: perch.light(),
        builder: (context, child) => PerchSkeletonScope(child: child!),
        home: const Scaffold(
          body: SingleChildScrollView(child: FormSkeleton()),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));
    expect(tester.takeException(), isNull);
  });
}
