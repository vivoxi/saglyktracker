import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/providers.dart';
import '../food/food_providers.dart' show localDateString;

/// Which series the Progress screen is charting.
enum ProgressMetric { calories, fasting, weight }

/// One day's aggregated value (kcal for calories, hours for fasting).
class DayValue {
  const DayValue(this.date, this.value);
  final DateTime date;
  final double value;
}

DateTime _today() {
  final n = DateTime.now();
  return DateTime(n.year, n.month, n.day);
}

/// Builds an index lookup from each day's date-string to its slot, so entries
/// can be bucketed without re-parsing dates.
Map<String, int> _dayIndex(DateTime start, int days) {
  final idx = <String, int>{};
  for (var i = 0; i < days; i++) {
    idx[localDateString(start.add(Duration(days: i)))] = i;
  }
  return idx;
}

/// Daily total calories for the trailing [days]-day window ending today.
final caloriesSeriesProvider =
    StreamProvider.family<List<DayValue>, int>((ref, days) {
  final db = ref.watch(databaseProvider);
  final today = _today();
  final start = today.subtract(Duration(days: days - 1));
  return db
      .watchDiaryBetween(localDateString(start), localDateString(today))
      .map((entries) {
    final idx = _dayIndex(start, days);
    final vals = List<double>.filled(days, 0);
    for (final e in entries) {
      final i = idx[e.localDate];
      if (i != null) vals[i] += e.kcal;
    }
    return [
      for (var i = 0; i < days; i++)
        DayValue(start.add(Duration(days: i)), vals[i]),
    ];
  });
});

/// Daily fasting hours (sum of finished sessions, bucketed by start day) for
/// the trailing [days]-day window ending today.
final fastingSeriesProvider =
    StreamProvider.family<List<DayValue>, int>((ref, days) {
  final db = ref.watch(databaseProvider);
  final today = _today();
  final start = today.subtract(Duration(days: days - 1));
  final end = today.add(const Duration(days: 1));
  return db.watchFastsBetween(start, end).map((sessions) {
    final idx = _dayIndex(start, days);
    final vals = List<double>.filled(days, 0);
    for (final s in sessions) {
      final i = idx[localDateString(s.startAt)];
      if (i != null && s.endAt != null) {
        vals[i] += s.endAt!.difference(s.startAt).inMinutes / 60.0;
      }
    }
    return [
      for (var i = 0; i < days; i++)
        DayValue(start.add(Duration(days: i)), vals[i]),
    ];
  });
});

/// Last weight recorded on each day of the trailing [days]-day window. Days
/// with no measurement carry 0, which the chart treats as "no point" (nobody
/// weighs 0 kg) so the line renders only across real measurements.
final weightSeriesProvider =
    StreamProvider.family<List<DayValue>, int>((ref, days) {
  final db = ref.watch(databaseProvider);
  final today = _today();
  final start = today.subtract(Duration(days: days - 1));
  return db
      .watchWeightsBetween(localDateString(start), localDateString(today))
      .map((entries) {
    final idx = _dayIndex(start, days);
    final vals = List<double>.filled(days, 0);
    // entries are oldest-first, so the last write for a day wins.
    for (final e in entries) {
      final i = idx[e.localDate];
      if (i != null) vals[i] = e.kg;
    }
    return [
      for (var i = 0; i < days; i++)
        DayValue(start.add(Duration(days: i)), vals[i]),
    ];
  });
});
