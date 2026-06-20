import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/database.dart';
import '../../core/db/providers.dart';
import '../food/food_providers.dart' show localDateString;

/// Today's calendar date as a yyyy-MM-dd string.
String todayString() => localDateString(DateTime.now());

/// Sum of today's logged calories.
final todayCaloriesProvider = StreamProvider<double>((ref) {
  final db = ref.watch(databaseProvider);
  return db.watchDiaryForDate(todayString()).map(
        (entries) => entries.fold<double>(0, (s, e) => s + e.kcal),
      );
});

/// Cups of water logged today.
final todayWaterProvider = StreamProvider<int>((ref) {
  return ref.watch(databaseProvider).watchWaterForDate(todayString());
});

/// Most recent weight measurement, or null.
final latestWeightProvider = StreamProvider<WeightEntry?>((ref) {
  return ref.watch(databaseProvider).watchLatestWeight();
});

/// Recent weights (oldest-first) for the Today sparkline.
final recentWeightsProvider = StreamProvider<List<WeightEntry>>((ref) {
  return ref.watch(databaseProvider).watchRecentWeights();
});
