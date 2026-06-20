import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:saglykly_adim/core/db/database.dart';
import 'package:saglykly_adim/core/db/providers.dart';
import 'package:saglykly_adim/features/food/food_providers.dart';
import 'package:saglykly_adim/features/progress/progress_providers.dart';

void main() {
  test('water tally upserts per day', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final today = localDateString(DateTime.now());

    expect(await db.watchWaterForDate(today).first, 0);
    await db.setWaterCups(today, 1);
    await db.setWaterCups(today, 2);
    expect(await db.watchWaterForDate(today).first, 2);

    await db.close();
  });

  test('weight log: latest reflects most recent measurement', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final now = DateTime.now();

    await db.addWeight(WeightEntriesCompanion.insert(
      id: 'w1',
      localDate: localDateString(now.subtract(const Duration(days: 3))),
      kg: 73.0,
      recordedAt: now.subtract(const Duration(days: 3)),
    ));
    await db.addWeight(WeightEntriesCompanion.insert(
      id: 'w2',
      localDate: localDateString(now),
      kg: 72.4,
      recordedAt: now,
    ));

    final latest = await db.watchLatestWeight().first;
    expect(latest, isNotNull);
    expect(latest!.kg, 72.4);

    final recent = await db.watchRecentWeights().first;
    expect(recent.length, 2);
    expect(recent.first.kg, 73.0); // oldest-first
    expect(recent.last.kg, 72.4);

    await db.close();
  });

  test('weight series places the day-last measurement, 0 for empty days',
      () async {
    final db = AppDatabase(NativeDatabase.memory());
    final container =
        ProviderContainer(overrides: [databaseProvider.overrideWithValue(db)]);
    final now = DateTime.now();

    await db.addWeight(WeightEntriesCompanion.insert(
      id: 'w1',
      localDate: localDateString(now),
      kg: 72.4,
      recordedAt: now,
    ));

    container.listen(weightSeriesProvider(7), (_, _) {},
        fireImmediately: true);
    final series = await container.read(weightSeriesProvider(7).future);
    expect(series.length, 7);
    expect(series.last.value, 72.4); // today
    expect(series.first.value, 0); // 6 days ago, no entry

    container.dispose();
    await db.close();
  });
}
