import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:saglykly_adim/core/db/database.dart';
import 'package:saglykly_adim/core/db/providers.dart';
import 'package:saglykly_adim/features/food/food_providers.dart';
import 'package:saglykly_adim/features/progress/progress_providers.dart';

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
  test('calories series buckets entries into the trailing 7 days', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final container =
        ProviderContainer(overrides: [databaseProvider.overrideWithValue(db)]);

    final today = DateTime.now();
    final twoDaysAgo = today.subtract(const Duration(days: 2));

    await db.addDiaryEntry(_entry('a', today, 500));
    await db.addDiaryEntry(_entry('b', today, 300));
    await db.addDiaryEntry(_entry('c', twoDaysAgo, 400));

    // Keep the StreamProvider alive so its drift subscription isn't auto-
    // disposed before the first emission lands.
    container.listen(caloriesSeriesProvider(7), (_, _) {},
        fireImmediately: true);
    final series = await container.read(caloriesSeriesProvider(7).future);
    expect(series.length, 7);
    // Today is the last slot; two entries sum there.
    expect(series.last.value, 800);
    // Two days ago is two slots before the end (index 4 of 0..6).
    expect(series[4].value, 400);
    // A day with no entries stays at zero.
    expect(series[3].value, 0);

    container.dispose();
    await db.close();
  });

  test('fasting series sums finished-session hours per start day', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final container =
        ProviderContainer(overrides: [databaseProvider.overrideWithValue(db)]);

    final start = DateTime.now().subtract(const Duration(hours: 16));
    await db.startFast(
      FastingSessionsCompanion.insert(
        id: 'f1',
        protocol: '16:8',
        targetHours: 16,
        startAt: start,
      ),
    );
    await db.endFast('f1', start.add(const Duration(hours: 16)),
        reachedGoal: true);

    container.listen(fastingSeriesProvider(7), (_, _) {},
        fireImmediately: true);
    final series = await container.read(fastingSeriesProvider(7).future);
    expect(series.length, 7);
    final total = series.fold<double>(0, (s, d) => s + d.value);
    expect(total, closeTo(16, 0.001));

    container.dispose();
    await db.close();
  });
}
