import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:perch_client/perch_client.dart' show PerchException;
import 'package:perch_flutter/core/errors/failures.dart';
import 'package:perch_flutter/core/l10n/generated/app_localizations_en.dart';
import 'package:perch_flutter/core/l10n/generated/app_localizations_es.dart';
import 'package:perch_flutter/core/l10n/l10n.dart';
import 'package:perch_flutter/core/l10n/locale_cubit.dart';
import 'package:perch_flutter/core/session/session_mode_cubit.dart';
import 'package:perch_flutter/core/theme/perch_theme.dart';
import 'package:perch_flutter/core/theme/theme.dart';
import 'package:perch_flutter/core/theme/theme_mode_cubit.dart';
import 'package:perch_flutter/core/utils/dates.dart';
import 'package:perch_flutter/core/widgets/locale_button.dart';
import 'package:perch_flutter/features/auth/presentation/welcome_screen.dart';
import 'package:perch_logic/perch_logic.dart' as logic;
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  late SharedPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
  });

  group('LocaleCubit', () {
    test(
      'starts at system (null) and cycles System -> en -> es -> System',
      () async {
        final cubit = LocaleCubit(prefs);
        expect(cubit.state, isNull);

        await cubit.cycle();
        expect(cubit.state, const Locale('en'));
        expect(prefs.getString('app_locale'), 'en');

        await cubit.cycle();
        expect(cubit.state, const Locale('es'));
        expect(prefs.getString('app_locale'), 'es');

        await cubit.cycle();
        expect(cubit.state, isNull);
        expect(prefs.getString('app_locale'), isNull);
      },
    );

    test('restores persisted locale on restart', () async {
      await prefs.setString('app_locale', 'es');
      final cubit = LocaleCubit(prefs);
      expect(cubit.state, const Locale('es'));
    });
  });

  group('Failure localization', () {
    final en = AppLocalizationsEn();
    final es = AppLocalizationsEs();

    test('localizes transport and auth failures in English and Spanish', () {
      const failures = <Failure>[
        NetworkFailure(),
        ServerFailure(),
        AuthFailure(),
        UnexpectedFailure(),
        OnboardingNameRequiredFailure(),
      ];
      for (final f in failures) {
        final enText = f.localize(en);
        final esText = f.localize(es);
        expect(enText, isNotEmpty);
        expect(esText, isNotEmpty);
        expect(esText, isNot(enText));
      }

      for (final code in AuthErrorCode.values) {
        final f = AuthValidationFailure(code);
        expect(f.localize(en), isNotEmpty);
        expect(f.localize(es), isNotEmpty);
        expect(f.localize(es), isNot(f.localize(en)));
      }
    });

    test('localizes every PerchErrorCode in both English and Spanish', () {
      for (final code in logic.PerchErrorCode.values) {
        final failure = failureFrom(
          PerchException(
            message: 'fallback',
            code: code.name,
            args: const ['USD', 'HNL'],
          ),
        );
        expect(failure, isA<ValidationFailure>());
        final enText = failure.localize(en);
        final esText = failure.localize(es);
        expect(enText, isNotEmpty, reason: 'missing EN for $code');
        expect(esText, isNotEmpty, reason: 'missing ES for $code');
        expect(esText, isNot(enText), reason: 'untranslated ES for $code');
      }
    });

    test('falls back to raw message when PerchException has no known code', () {
      final failure = failureFrom(
        PerchException(message: 'Custom backend detail.'),
      );
      expect(failure.localize(en), 'Custom backend detail.');
      expect(failure.localize(es), 'Custom backend detail.');
    });

    test('composed plural helpers format naturally in English and Spanish', () {
      expect(en.importSummary(1, 0), '1 entry added.');
      expect(es.importSummary(1, 0), '1 registro agregado.');
      expect(
        es.importSummary(3, 1),
        '3 registros agregados; 1 no se pudo incluir.',
      );
      expect(
        es.mergeConfirmMessage('Café', 'Comer fuera', 1, 0, false),
        contains('Se moverá 1 movimiento'),
      );
      expect(
        es.mergeConfirmMessage('Café', 'Comer fuera', 2, 1, true),
        contains('Se moverán 2 movimientos y 1 regla recurrente'),
      );
    });
  });

  group('Dates & WelcomeScreen bilingual rendering', () {
    final perch = PerchTheme(MaterialTheme(const TextTheme()));

    testWidgets('Dates formats in English and Spanish locales', (tester) async {
      late String enMonth, esMonth, enToday, esToday, enShort, esShort;
      final date = DateTime(2026, 7, 9);

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: perchLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) {
              enMonth = Dates.monthTitle(context, 2026, 7);
              enToday = Dates.dayHeader(context, date, now: date);
              enShort = Dates.shortDate(context, date);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      expect(enMonth, 'July 2026');
      expect(enToday, 'Today');
      expect(enShort, contains('Jul'));

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('es'),
          localizationsDelegates: perchLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) {
              esMonth = Dates.monthTitle(context, 2026, 7);
              esToday = Dates.dayHeader(context, date, now: date);
              esShort = Dates.shortDate(context, date);
              return const SizedBox.shrink();
            },
          ),
        ),
      );
      expect(esMonth.toLowerCase(), contains('julio'));
      expect(esToday, 'Hoy');
      expect(esShort.toLowerCase(), contains('jul'));
    });

    testWidgets(
      'WelcomeScreen switches live to Spanish via LocaleButton at 360px and 1.5x text scale',
      (tester) async {
        tester.view.physicalSize = const Size(360, 740);
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          MultiBlocProvider(
            providers: [
              BlocProvider(create: (_) => SessionModeCubit(prefs)),
              BlocProvider(create: (_) => ThemeModeCubit(prefs)),
              BlocProvider(create: (_) => LocaleCubit(prefs)),
            ],
            child: BlocBuilder<LocaleCubit, Locale?>(
              builder: (context, locale) => MaterialApp(
                locale: locale ?? const Locale('en'),
                localizationsDelegates: perchLocalizationsDelegates,
                supportedLocales: AppLocalizations.supportedLocales,
                theme: perch.light(),
                builder: (context, child) => MediaQuery(
                  data: MediaQuery.of(
                    context,
                  ).copyWith(textScaler: const TextScaler.linear(1.5)),
                  child: child!,
                ),
                home: const WelcomeScreen(),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('Welcome to Perch'), findsOneWidget);

        // Tap LocaleButton twice: System -> English -> Español.
        await tester.tap(find.byType(LocaleButton));
        await tester.pumpAndSettle();
        await tester.tap(find.byType(LocaleButton));
        await tester.pumpAndSettle();

        expect(find.text('Bienvenido a Perch'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  });
}
