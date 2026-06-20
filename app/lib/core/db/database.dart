import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'database.g.dart';

const defaultMetricCalorieGoal = 2000.0;
const defaultMetricStepsGoal = 10000;
const defaultMetricWaterGoal = 8;

const _metricGoalsRowId = 1;

/// Food groupings. Russian names are added here because the seed CSV only
/// carries the Turkmen category.
class FoodCategories extends Table {
  IntColumn get id => integer()();
  TextColumn get nameTk => text()();
  TextColumn get nameRu => text()();
  IntColumn get sortOrder => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Seed food database (mirrors `foods_tk_v1.csv`). Integer ids are stable and
/// come straight from the CSV. Recipe/review metadata is preserved so the local
/// verification workflow survives into the app.
class FoodItems extends Table {
  IntColumn get id => integer()();
  TextColumn get nameTk => text()();
  TextColumn get nameRu => text()();
  IntColumn get categoryId => integer().references(FoodCategories, #id)();
  TextColumn get portionTk => text()();
  TextColumn get portionRu => text()();
  RealColumn get grams => real()();
  RealColumn get kcal => real()();
  RealColumn get carbG => real()();
  RealColumn get proteinG => real()();
  RealColumn get fatG => real()();
  TextColumn get servingMeasure => text().withDefault(const Constant('g'))();
  TextColumn get sourceType => text().nullable()();
  TextColumn get confidence => text().nullable()();
  BoolColumn get needsLocalVerification =>
      boolean().withDefault(const Constant(false))();
  IntColumn get datasetVersion => integer().withDefault(const Constant(1))();
  BoolColumn get active => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

/// User-created foods. UUID ids since they are mutable, user-owned records.
class CustomFoods extends Table {
  TextColumn get id => text()();
  TextColumn get nameTk => text()();
  TextColumn get nameRu => text()();
  TextColumn get portionTk => text()();
  TextColumn get portionRu => text()();
  RealColumn get grams => real()();
  RealColumn get kcal => real()();
  RealColumn get carbG => real()();
  RealColumn get proteinG => real()();
  RealColumn get fatG => real()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
  BoolColumn get archived => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Logged food. Nutrition + names are snapshotted at log time so later seed
/// corrections (like the portion review) never rewrite a user's history.
class FoodDiaryEntries extends Table {
  TextColumn get id => text()();
  TextColumn get refType => text()(); // 'seed' | 'custom'
  TextColumn get refId => text()();
  DateTimeColumn get consumedAt => dateTime()();
  TextColumn get localDate => text()(); // yyyy-MM-dd, for date grouping
  TextColumn get mealType => text()(); // breakfast | lunch | snack | dinner
  RealColumn get quantity => real()(); // number of portions
  RealColumn get grams => real()();
  RealColumn get kcal => real()();
  RealColumn get carbG => real()();
  RealColumn get proteinG => real()();
  RealColumn get fatG => real()();
  TextColumn get nameTkSnapshot => text()();
  TextColumn get nameRuSnapshot => text()();
  TextColumn get portionTkSnapshot => text()();
  TextColumn get portionRuSnapshot => text()();

  @override
  Set<Column> get primaryKey => {id};
}

class FoodFavorites extends Table {
  TextColumn get id => text()();
  TextColumn get refType => text()();
  TextColumn get refId => text()();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

/// Time-restricted-eating sessions. A session is "active" while [endAt] is null.
/// [targetHours] is the chosen fasting window (e.g. 16 for 16:8); [protocol]
/// carries the preset code ('16:8') or 'custom'. This is a neutral log — it
/// records what the user chose to track, never a recommendation.
class FastingSessions extends Table {
  TextColumn get id => text()();
  TextColumn get protocol => text()();
  RealColumn get targetHours => real()();
  DateTimeColumn get startAt => dateTime()();
  DateTimeColumn get endAt => dateTime().nullable()();
  BoolColumn get reachedGoal => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

/// Weight log. One row per measurement; the latest by [recordedAt] is the
/// current weight. A neutral record — no target weight, no judgment.
class WeightEntries extends Table {
  TextColumn get id => text()();
  TextColumn get localDate => text()(); // yyyy-MM-dd
  RealColumn get kg => real()();
  DateTimeColumn get recordedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Daily water tally — one row per day, keyed by date.
class WaterLog extends Table {
  TextColumn get localDate => text()(); // yyyy-MM-dd
  IntColumn get cups => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {localDate};
}

/// User-editable daily reference values. These are neutral references shared by
/// Today, Food, and Progress; they are never interpreted as pass/fail targets.
class MetricGoals extends Table {
  IntColumn get id =>
      integer().withDefault(const Constant(_metricGoalsRowId))();
  RealColumn get calorieGoal =>
      real().withDefault(const Constant(defaultMetricCalorieGoal))();
  IntColumn get stepsGoal =>
      integer().withDefault(const Constant(defaultMetricStepsGoal))();
  IntColumn get waterGoal =>
      integer().withDefault(const Constant(defaultMetricWaterGoal))();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    FoodCategories,
    FoodItems,
    CustomFoods,
    FoodDiaryEntries,
    FoodFavorites,
    FastingSessions,
    WeightEntries,
    WaterLog,
    MetricGoals,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'saglykly_adim'));

  @override
  int get schemaVersion => 4;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.createTable(fastingSessions);
      }
      if (from < 3) {
        await m.createTable(weightEntries);
        await m.createTable(waterLog);
      }
      if (from < 4) {
        await m.createTable(metricGoals);
      }
    },
  );

  Future<void> _ensureMetricGoals() async {
    final existing =
        await (select(metricGoals)
              ..where((t) => t.id.equals(_metricGoalsRowId))
              ..limit(1))
            .getSingleOrNull();
    if (existing != null) return;

    await into(metricGoals).insert(
      const MetricGoalsCompanion(
        id: Value(_metricGoalsRowId),
        calorieGoal: Value(defaultMetricCalorieGoal),
        stepsGoal: Value(defaultMetricStepsGoal),
        waterGoal: Value(defaultMetricWaterGoal),
      ),
      mode: InsertMode.insertOrIgnore,
    );
  }

  Stream<MetricGoal> watchMetricGoals() async* {
    await _ensureMetricGoals();
    yield* (select(
      metricGoals,
    )..where((t) => t.id.equals(_metricGoalsRowId))).watchSingle();
  }

  Future<MetricGoal> metricGoalsOnce() async {
    await _ensureMetricGoals();
    return (select(
      metricGoals,
    )..where((t) => t.id.equals(_metricGoalsRowId))).getSingle();
  }

  Future<void> setMetricGoals({
    required double calorieGoal,
    required int stepsGoal,
    required int waterGoal,
  }) {
    return into(metricGoals).insertOnConflictUpdate(
      MetricGoalsCompanion(
        id: const Value(_metricGoalsRowId),
        calorieGoal: Value(calorieGoal),
        stepsGoal: Value(stepsGoal),
        waterGoal: Value(waterGoal),
      ),
    );
  }

  Future<int> foodItemCount() async {
    final c = countAll();
    final q = selectOnly(foodItems)..addColumns([c]);
    return await q.map((r) => r.read(c)!).getSingle();
  }

  Future<List<FoodItem>> searchFoods(String query, {int limit = 50}) {
    final q = (select(foodItems)..where((t) => t.active.equals(true)));
    if (query.trim().isNotEmpty) {
      final like = '%${query.trim()}%';
      q.where((t) => t.nameTk.like(like) | t.nameRu.like(like));
    }
    q.limit(limit);
    return q.get();
  }

  Future<List<FoodDiaryEntry>> diaryForDate(String localDate) {
    return (select(foodDiaryEntries)
          ..where((t) => t.localDate.equals(localDate))
          ..orderBy([(t) => OrderingTerm(expression: t.consumedAt)]))
        .get();
  }

  Stream<List<FoodDiaryEntry>> watchDiaryForDate(String localDate) {
    return (select(foodDiaryEntries)
          ..where((t) => t.localDate.equals(localDate))
          ..orderBy([(t) => OrderingTerm(expression: t.consumedAt)]))
        .watch();
  }

  Future<void> addDiaryEntry(FoodDiaryEntriesCompanion entry) =>
      into(foodDiaryEntries).insert(entry);

  Future<void> deleteDiaryEntry(String id) =>
      (delete(foodDiaryEntries)..where((t) => t.id.equals(id))).go();

  // ---- Fasting ----

  /// The currently running fast (endAt null), or null if not fasting.
  Stream<FastingSession?> watchActiveFast() {
    return (select(fastingSessions)
          ..where((t) => t.endAt.isNull())
          ..orderBy([
            (t) => OrderingTerm(expression: t.startAt, mode: OrderingMode.desc),
          ])
          ..limit(1))
        .watchSingleOrNull();
  }

  /// Finished fasts, most recent first.
  Stream<List<FastingSession>> watchFastHistory({int limit = 30}) {
    return (select(fastingSessions)
          ..where((t) => t.endAt.isNotNull())
          ..orderBy([
            (t) => OrderingTerm(expression: t.startAt, mode: OrderingMode.desc),
          ])
          ..limit(limit))
        .watch();
  }

  /// One-shot read of the running fast (endAt null), or null if not fasting.
  Future<FastingSession?> activeFastOnce() {
    return (select(fastingSessions)
          ..where((t) => t.endAt.isNull())
          ..orderBy([
            (t) => OrderingTerm(expression: t.startAt, mode: OrderingMode.desc),
          ])
          ..limit(1))
        .getSingleOrNull();
  }

  Future<void> startFast(FastingSessionsCompanion session) =>
      into(fastingSessions).insert(session);

  Future<void> endFast(
    String id,
    DateTime endAt, {
    required bool reachedGoal,
  }) => (update(fastingSessions)..where((t) => t.id.equals(id))).write(
    FastingSessionsCompanion(
      endAt: Value(endAt),
      reachedGoal: Value(reachedGoal),
    ),
  );

  // ---- Stats ----

  /// Diary entries whose localDate falls in [startDate, endDate] (inclusive).
  /// localDate is yyyy-MM-dd so lexical comparison matches chronological order.
  Stream<List<FoodDiaryEntry>> watchDiaryBetween(
    String startDate,
    String endDate,
  ) {
    return (select(foodDiaryEntries)..where(
          (t) =>
              t.localDate.isBiggerOrEqualValue(startDate) &
              t.localDate.isSmallerOrEqualValue(endDate),
        ))
        .watch();
  }

  /// Finished fasts started within [start, end) — end is exclusive.
  Stream<List<FastingSession>> watchFastsBetween(DateTime start, DateTime end) {
    return (select(fastingSessions)..where(
          (t) =>
              t.endAt.isNotNull() &
              t.startAt.isBiggerOrEqualValue(start) &
              t.startAt.isSmallerThanValue(end),
        ))
        .watch();
  }

  // ---- Weight ----

  /// Most recent weight measurement, or null if none logged.
  Stream<WeightEntry?> watchLatestWeight() {
    return (select(weightEntries)
          ..orderBy([
            (t) =>
                OrderingTerm(expression: t.recordedAt, mode: OrderingMode.desc),
          ])
          ..limit(1))
        .watchSingleOrNull();
  }

  /// Recent measurements oldest-first, for the Today sparkline.
  Stream<List<WeightEntry>> watchRecentWeights({int limit = 14}) {
    return (select(weightEntries)
          ..orderBy([
            (t) =>
                OrderingTerm(expression: t.recordedAt, mode: OrderingMode.desc),
          ])
          ..limit(limit))
        .watch()
        .map((rows) => rows.reversed.toList());
  }

  /// All measurements in [startDate, endDate] (inclusive), oldest-first.
  Stream<List<WeightEntry>> watchWeightsBetween(
    String startDate,
    String endDate,
  ) {
    return (select(weightEntries)
          ..where(
            (t) =>
                t.localDate.isBiggerOrEqualValue(startDate) &
                t.localDate.isSmallerOrEqualValue(endDate),
          )
          ..orderBy([(t) => OrderingTerm(expression: t.recordedAt)]))
        .watch();
  }

  Future<void> addWeight(WeightEntriesCompanion entry) =>
      into(weightEntries).insert(entry);

  // ---- Water ----

  /// Cups logged for [localDate] (0 if no row yet).
  Stream<int> watchWaterForDate(String localDate) {
    return (select(waterLog)..where((t) => t.localDate.equals(localDate)))
        .watchSingleOrNull()
        .map((row) => row?.cups ?? 0);
  }

  Future<void> setWaterCups(String localDate, int cups) {
    return into(
      waterLog,
    ).insertOnConflictUpdate(WaterLogData(localDate: localDate, cups: cups));
  }
}
