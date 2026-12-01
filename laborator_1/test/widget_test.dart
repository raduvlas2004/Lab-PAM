import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:calculator_imc/main.dart';

void main() {
  testWidgets('Calculează IMC și afișează categoria', (tester) async {
    await tester.pumpWidget(const CalculatorApp());
    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), '70');
    await tester.enterText(fields.at(1), '175');
    await tester.ensureVisible(find.text('Calculează IMC'));
    await tester.tap(find.text('Calculează IMC'));
    await tester.pumpAndSettle();
    expect(find.text('22.86'), findsOneWidget);
    expect(find.text('Normal'), findsOneWidget);
  });
}
