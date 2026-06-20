import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:saglykly_adim/core/db/database.dart';
import 'package:saglykly_adim/core/db/providers.dart';
import 'package:saglykly_adim/core/metric_goals.dart';

void main() {
  test('metric goals provider emits defaults and live updates', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final container = ProviderContainer(
      overrides: [databaseProvider.overrideWithValue(db)],
    );
    final updated = CompleterMetricGoals();

    final sub = container.listen(metricGoalsProvider, (_, next) {
      final value = next.value;
      if (value != null && value.stepsGoal == 9000) {
        updated.complete(value);
      }
    }, fireImmediately: true);

    final defaults = await container.read(metricGoalsProvider.future);
    expect(defaults.calorieGoal, defaultMetricCalorieGoal);
    expect(defaults.stepsGoal, defaultMetricStepsGoal);
    expect(defaults.waterGoal, defaultMetricWaterGoal);

    await db.setMetricGoals(calorieGoal: 1800, stepsGoal: 9000, waterGoal: 10);

    final changed = await updated.future.timeout(const Duration(seconds: 2));
    expect(changed.calorieGoal, 1800);
    expect(changed.stepsGoal, 9000);
    expect(changed.waterGoal, 10);

    sub.close();
    container.dispose();
    await db.close();
  });

  test('v3 to v4 upgrade creates metric_goals and seeds defaults', () async {
    final db = AppDatabase(
      NativeDatabase.memory(
        setup: (rawDb) => rawDb.execute('PRAGMA user_version = 3'),
      ),
    );

    final goals = await db.metricGoalsOnce();
    expect(goals.calorieGoal, defaultMetricCalorieGoal);
    expect(goals.stepsGoal, defaultMetricStepsGoal);
    expect(goals.waterGoal, defaultMetricWaterGoal);

    await db.close();
  });
}

class CompleterMetricGoals {
  final _completer = Completer<MetricGoalValues>();

  Future<MetricGoalValues> get future => _completer.future;

  void complete(MetricGoalValues value) {
    if (!_completer.isCompleted) _completer.complete(value);
  }
}
