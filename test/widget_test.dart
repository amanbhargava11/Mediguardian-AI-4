import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mediguardian_ai/app/app.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {

    await tester.pumpWidget(
      const MediGuardianApp(),
    );

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}