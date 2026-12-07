import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:project_awaken/design_system/components/awaken_metrics.dart';

void main() {
  testWidgets('Metric grid adapts to a narrow viewport', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Align(
            alignment: Alignment.topLeft,
            child: SizedBox(
              width: 320,
              child: AwakenMetricGrid(
                children: [
                  AwakenMetric(
                    label: 'Completed',
                    value: '12',
                    icon: Icons.check,
                    color: Colors.teal,
                  ),
                  AwakenMetric(
                    label: 'Pending',
                    value: '4',
                    icon: Icons.pending,
                    color: Colors.orange,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    expect(find.text('Completed'), findsOneWidget);
    expect(find.text('Pending'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
