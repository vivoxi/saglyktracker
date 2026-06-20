import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:saglykly_adim/theme/karakum.dart';
import 'package:saglykly_adim/widgets/progress_ring.dart';

void main() {
  testWidgets('ProgressRing renders centered text and clamps high fractions', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: KarakumTheme.light(),
        home: const Scaffold(
          body: Center(
            child: ProgressRing(fraction: 1.6, big: '2 500', sub: 'kkal'),
          ),
        ),
      ),
    );

    expect(find.text('2 500'), findsOneWidget);
    expect(find.text('KKAL'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('ProgressRing renders small rings without text', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: KarakumTheme.light(),
        home: const Scaffold(
          body: Center(
            child: ProgressRing(fraction: -0.2, size: 58, stroke: 7),
          ),
        ),
      ),
    );

    expect(find.byType(ProgressRing), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
