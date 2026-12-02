import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:azal_platform/main.dart';

void main() {
  testWidgets('Azal Soft home page renders in English',n      (WidgetTester tester) async {
    await tester.pumpWidget(const AzalSoftApp());

    expect(find.text('Azal Soft'), findsOneWidget);
    expect(
      find.text('Digital solutions that make a difference.'),
      findsOneWidget,
    );
    expect(find.text('Explore Our Projects'), findsOneWidget);
  });
}
