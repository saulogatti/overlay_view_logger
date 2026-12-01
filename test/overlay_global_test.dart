import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:overlay_view_logger/main.dart';

void main() {
  testWidgets(
    'O painel fecha pelo botão e pelo Voltar preservando rota e texto',
    (tester) async {
      await tester.pumpWidget(const MainApp());
      await tester.pumpAndSettle();

      final Finder open = find.byType(FloatingActionButton);
      final Finder close = find.byIcon(Icons.close);
      await tester.tap(open);
      await tester.pumpAndSettle();
      expect(close, findsOneWidget);
      await tester.tap(close);
      await tester.pumpAndSettle();

      final NavigatorState navigator = tester.state<NavigatorState>(
        find.byType(Navigator),
      );

      navigator.push(
        MaterialPageRoute<void>(
          builder: (_) => const Scaffold(body: TextField()),
        ),
      );
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'rascunho');

      for (final systemBack in [false, true]) {
        await tester.tap(open);
        await tester.pumpAndSettle();
        expect(close, findsOneWidget);
        if (systemBack) {
          await tester.binding.handlePopRoute();
        } else {
          await tester.tap(close);
        }
        await tester.pumpAndSettle();
        expect(close, findsNothing);
        expect(find.text('rascunho'), findsOneWidget);
        expect(navigator.canPop(), isTrue);
      }
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.byType(HomePage), findsOneWidget);
    },
  );
}
