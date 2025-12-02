import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('Mostrar un texto simple en pantalla', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: Text('Transacciones'))),
    );

    expect(find.text('Transacciones'), findsOneWidget);
  });
}
