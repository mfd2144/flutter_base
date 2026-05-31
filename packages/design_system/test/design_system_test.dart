import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('AppButton renders label', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: AppButton(label: 'Test', onPressed: () {}),
        ),
      ),
    );
    expect(find.text('Test'), findsOneWidget);
  });

  testWidgets('AppLoading renders', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: AppLoading())),
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
