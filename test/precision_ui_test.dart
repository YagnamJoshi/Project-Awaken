import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:project_awaken/design_system/awaken_theme.dart';
import 'package:project_awaken/design_system/components/precision_widgets.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('Precision ring and surface render in $brightness', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: awakenTheme(brightness),
          home: const Scaffold(
            body: Center(
              child: PrecisionSurface(
                child: SizedBox(
                  width: 240,
                  height: 240,
                  child: PrecisionRing(
                    value: .75,
                    dial: true,
                    child: Text('25:00'),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('25:00'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
