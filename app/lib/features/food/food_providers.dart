import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/database.dart';
import '../../core/db/providers.dart';

const mealTypes = ['breakfast', 'lunch', 'snack', 'dinner'];

String localDateString(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';

/// The day the Food screen is showing. Defaults to today.
class FoodDateController extends Notifier<DateTime> {
  @override
  DateTime build() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  void shift(int days) => state = state.add(Duration(days: days));
}

final foodDateProvider =
    NotifierProvider<FoodDateController, DateTime>(FoodDateController.new);

/// Live diary entries for the selected day.
final diaryProvider = StreamProvider<List<FoodDiaryEntry>>((ref) {
  final db = ref.watch(databaseProvider);
  final date = ref.watch(foodDateProvider);
  return db.watchDiaryForDate(localDateString(date));
});
