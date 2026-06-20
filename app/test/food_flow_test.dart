import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:saglykly_adim/core/db/database.dart';
import 'package:saglykly_adim/core/db/food_seed.dart';
import 'package:saglykly_adim/core/db/providers.dart';
import 'package:saglykly_adim/core/fallback_localizations.dart';
import 'package:saglykly_adim/features/food/food_providers.dart';
import 'package:saglykly_adim/features/food/food_screen.dart';
import 'package:saglykly_adim/l10n/l10n.dart';
import 'package:saglykly_adim/theme/karakum.dart';

void main() {
  testWidgets('add-food flow logs an entry and updates the total',
      (tester) async {
    final db = AppDatabase(NativeDatabase.memory());
    await seedFoodDatabase(db, File('assets/foods_tk_v1.csv').readAsStringSync());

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
          home: const Scaffold(body: FoodScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Open the search sheet via the persistent "Iýmit goş" button.
    await tester.tap(find.text('Iýmit goş'));
    await tester.pumpAndSettle();

    // Search for a known seed food and pick it.
    await tester.enterText(find.byType(TextField), 'Banan');
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ListTile, 'Banan'));
    await tester.pumpAndSettle();
    await tester.pumpAndSettle();

    // Portion sheet: confirm with the default 1 portion.
    await tester.tap(find.text('Goş'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    // The entry is persisted for today with snapshotted nutrition...
    final today = localDateString(DateTime.now());
    final entries = await db.diaryForDate(today);
    expect(entries.length, 1);
    expect(entries.first.nameTkSnapshot, 'Banan');
    expect(entries.first.mealType, 'dinner');
    expect(entries.first.kcal, 105);

    // ...and the diary row + 105 kcal total are rendered.
    expect(find.text('Banan'), findsWidgets);
    expect(find.text('105'), findsWidgets);

    // Tear down: dispose the tree and close the db so the diary stream's
    // debounce timer and the snackbar timer don't outlive the test.
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 50));
    await db.close();
  });
}
