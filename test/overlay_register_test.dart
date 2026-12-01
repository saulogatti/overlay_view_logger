// import 'package:flutter_test/flutter_test.dart';

// import 'package:overlay_view_logger/overlay_register.dart';

// void main() {
//   test('adds one to input values', () {
//     final calculator = Calculator();
//     expect(calculator.addOne(2), 3);
//     expect(calculator.addOne(-7), -6);
//     expect(calculator.addOne(0), 1);
//   });
// }

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:overlay_view_logger/overlay_register.dart';

void main() {
  testWidgets(
    'Card compacto abre detalhes e a lixeira exclui só a linha escolhida',
    (tester) async {
      final repo = RegisterRepositoryImpl();
      await repo.removeAllRegisters();

      for (final title in ['Primeiro', 'Segundo']) {
        await repo.addRegister(
          RegisterEntity(
            title: title,
            description: 'Descrição completa de $title',
            tag: 'Rede',
            typeObject: 'String',
            typeRegister: TypeRegister.info,
          ),
        );
      }
      await tester.pumpWidget(
        const MaterialApp(home: Scaffold(body: OverlayAppView())),
      );
      await tester.pumpAndSettle();
      expect(find.text('Descrição completa de Segundo'), findsNothing);
      expect(
        tester.getSize(find.byType(Card).last).height,
        lessThanOrEqualTo(56),
      );

      await tester.tap(find.text('Segundo'));
      await tester.pumpAndSettle();
      expect(find.text('Detalhes do registro'), findsOneWidget);
      expect(find.text('Descrição completa de Segundo'), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();

      final NavigatorState navigator = tester.state<NavigatorState>(
        find.byType(Navigator),
      );
      navigator.push(
        MaterialPageRoute<void>(
          builder: (_) => const Scaffold(body: OverlayAppView()),
        ),
      );
      await tester.pumpAndSettle();

      final second = find.widgetWithText(Card, 'Segundo');
      await tester.tap(
        find.descendant(
          of: second,
          matching: find.byIcon(Icons.delete_outline),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Detalhes do registro'), findsNothing);
      expect(find.text('Primeiro'), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('Primeiro'), findsOneWidget);
      expect(find.text('Segundo'), findsNothing);
      expect(
        (await repo.getAllRegisters()).getOrNull!.single.title,
        'Primeiro',
      );
    },
  );
}
