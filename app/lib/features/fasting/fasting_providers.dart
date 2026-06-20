import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/db/database.dart';
import '../../core/db/providers.dart';

/// A time-restricted-eating preset. [fastHours] is the fasting window; the
/// eating window is the remainder of the 24h day. 'custom' sessions don't use
/// this list.
class FastingPlan {
  const FastingPlan(this.code, this.fastHours);
  final String code;
  final double fastHours;

  double get eatHours => 24 - fastHours;
}

const fastingPlans = [
  FastingPlan('14:10', 14),
  FastingPlan('16:8', 16),
  FastingPlan('18:6', 18),
  FastingPlan('20:4', 20),
];

/// The running fast, or null when not fasting.
final activeFastProvider = StreamProvider<FastingSession?>((ref) {
  return ref.watch(databaseProvider).watchActiveFast();
});

/// Finished fasts, most recent first.
final fastHistoryProvider = StreamProvider<List<FastingSession>>((ref) {
  return ref.watch(databaseProvider).watchFastHistory();
});
