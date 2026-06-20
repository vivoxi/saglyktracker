import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:saglykly_adim/core/db/database.dart';
import 'package:saglykly_adim/core/db/providers.dart';
import 'package:saglykly_adim/core/fallback_localizations.dart';
import 'package:saglykly_adim/features/food/food_providers.dart';
import 'package:saglykly_adim/features/progress/progress_screen.dart';
import 'package:saglykly_adim/l10n/l10n.dart';
import 'package:saglykly_adim/theme/karakum.dart';

FoodDiaryEntriesCompanion _entry(String id, DateTime when, double kcal) {
  return FoodDiaryEntriesCompanion.insert(
    id: id,
    refType: 'seed',
    refId: '1',
    consumedAt: when,
    localDate: localDateString(when),
    mealType: 'lunch',
    quantity: 1,
    grams: 100,
    kcal: kcal,
    carbG: 0,
    proteinG: 0,
    fatG: 0,
    nameTkSnapshot: 'x',
    nameRuSnapshot: 'x',
    portionTkSnapshot: 'p',
    portionRuSnapshot: 'p',
  );
}

void main() {
  testWidgets('ProgressScreen renders bars and weight line without overflow', (
    tester,
  ) async {
    final db = AppDatabase(NativeDatabase.memory());
    final today = DateTime.now();
    final yesterday = today.subtract(const Duration(days: 1));

    await db.addDiaryEntry(_entry('a', today, 600));
    await db.addDiaryEntry(_entry('b', yesterday, 450));
    await db.addWeight(
      WeightEntriesCompanion.insert(
        id: 'w1',
        localDate: localDateString(yesterday),
        kg: 72.8,
        recordedAt: yesterday,
      ),
    );
    await db.addWeight(
      WeightEntriesCompanion.insert(
        id: 'w2',
        localDate: localDateString(today),
        kg: 72.4,
        recordedAt: today,
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          locale: const Locale('tk'),
          theme: KarakumTheme.light(),
          localizationsDelegates: [
            ...appFallbackDelegates,
            ...L10n.localizationsDelegates,
          ],
          supportedLocales: L10n.supportedLocales,
          home: const Scaffold(body: ProgressScreen()),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Statistika'), findsOneWidget);
    expect(find.text('Günde ortaça'.toUpperCase()), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Agram'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));

    expect(find.text('Häzirki'.toUpperCase()), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 50));
    await db.close();
  });
}
