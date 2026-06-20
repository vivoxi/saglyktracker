import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'db/database.dart';
import 'db/providers.dart';

class MetricGoalValues {
  const MetricGoalValues({
    required this.calorieGoal,
    required this.stepsGoal,
    required this.waterGoal,
  });

  factory MetricGoalValues.fromRow(MetricGoal row) {
    return MetricGoalValues(
      calorieGoal: row.calorieGoal > 0
          ? row.calorieGoal
          : defaultMetricCalorieGoal,
      stepsGoal: row.stepsGoal > 0 ? row.stepsGoal : defaultMetricStepsGoal,
      waterGoal: row.waterGoal > 0 ? row.waterGoal : defaultMetricWaterGoal,
    );
  }

  final double calorieGoal;
  final int stepsGoal;
  final int waterGoal;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MetricGoalValues &&
          other.calorieGoal == calorieGoal &&
          other.stepsGoal == stepsGoal &&
          other.waterGoal == waterGoal;

  @override
  int get hashCode => Object.hash(calorieGoal, stepsGoal, waterGoal);
}

const defaultMetricGoalValues = MetricGoalValues(
  calorieGoal: defaultMetricCalorieGoal,
  stepsGoal: defaultMetricStepsGoal,
  waterGoal: defaultMetricWaterGoal,
);

final metricGoalsProvider = StreamProvider<MetricGoalValues>((ref) {
  final db = ref.watch(databaseProvider);
  return db.watchMetricGoals().map(MetricGoalValues.fromRow);
});

MetricGoalValues metricGoalsOrDefault(AsyncValue<MetricGoalValues> goals) =>
    goals.value ?? defaultMetricGoalValues;
