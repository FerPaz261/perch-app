import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:perch_flutter/core/theme/perch_theme.dart';
import 'package:perch_flutter/core/theme/theme.dart';
import 'package:perch_flutter/core/widgets/adaptive_sheet.dart';
import 'package:perch_flutter/core/widgets/list_detail.dart';

/// Expanded width layouts: list-detail panes and sheets that switch to
/// dialogs from 840dp.
void main() {
  final perch = PerchTheme(MaterialTheme(const TextTheme()));

  void setWidth(WidgetTester tester, double width) {
    tester.view.physicalSize = Size(width, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
  }

  testWidgets('list pane is 480dp and the detail caps at 720dp', (
    tester,
  ) async {
    setWidth(tester, 1100);
    await tester.pumpWidget(
      MaterialApp(
        theme: perch.light(),
        home: const Scaffold(
          body: ListDetailLayout(
            list: SizedBox.expand(key: Key('list')),
            detail: SizedBox.expand(key: Key('detail')),
            placeholder: SizedBox(),
          ),
        ),
      ),
    );
    expect(tester.getSize(find.byKey(const Key('list'))).width, 480);
    expect(tester.getSize(find.byKey(const Key('detail'))).width, 619);
  });

  testWidgets('list pane widens to 520dp from 1200dp; detail never > 720', (
    tester,
  ) async {
    setWidth(tester, 1600);
    await tester.pumpWidget(
      MaterialApp(
        theme: perch.light(),
        home: const Scaffold(
          body: ListDetailLayout(
            list: SizedBox.expand(key: Key('list')),
            detail: SizedBox.expand(key: Key('detail')),
            placeholder: SizedBox(),
          ),
        ),
      ),
    );
    expect(tester.getSize(find.byKey(const Key('list'))).width, 520);
    expect(tester.getSize(find.byKey(const Key('detail'))).width, 720);
  });

  for (final (width, dialog) in [(400.0, false), (1000.0, true)]) {
    testWidgets('showPerchSheet at ${width}dp opens a '
        '${dialog ? 'dialog' : 'bottom sheet'}', (tester) async {
      setWidth(tester, width);
      await tester.pumpWidget(
        MaterialApp(
          theme: perch.light(),
          home: Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => showPerchSheet<void>(
                  context,
                  builder: (_) => const Text('sheet body'),
                ),
                child: const Text('open'),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      expect(find.text('sheet body'), findsOneWidget);
      expect(find.byType(Dialog), dialog ? findsOneWidget : findsNothing);
      expect(find.byType(BottomSheet), dialog ? findsNothing : findsOneWidget);
    });
  }
}
