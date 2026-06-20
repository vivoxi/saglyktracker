import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:saglykly_adim/core/db/database.dart';
import 'package:saglykly_adim/core/db/food_seed.dart';

void main() {
  late AppDatabase db;
  final csv = File('assets/foods_tk_v1.csv').readAsStringSync();

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('seeds all 320 foods and 16 categories from the CSV', () async {
    await seedFoodDatabase(db, csv);

    expect(await db.foodItemCount(), 320);

    final categories = await db.select(db.foodCategories).get();
    expect(categories.length, 16);
    expect(
      categories.firstWhere((c) => c.nameTk == 'Çorbalar').nameRu,
      'Супы',
    );
  });

  test('Palaw row maps correctly with macros and category link', () async {
    await seedFoodDatabase(db, csv);

    final palaw =
        await (db.select(db.foodItems)..where((t) => t.id.equals(1))).getSingle();
    expect(palaw.nameTk, 'Palaw');
    expect(palaw.nameRu, 'Плов');
    expect(palaw.portionTk, '1 tarelka'); // reflects the portion review
    expect(palaw.grams, 300);
    expect(palaw.kcal, 600);
    expect(palaw.carbG, 70);
    expect(palaw.needsLocalVerification, true);

    final category = await (db.select(db.foodCategories)
          ..where((c) => c.id.equals(palaw.categoryId)))
        .getSingle();
    expect(category.nameTk, 'Milli tagamlar');
  });

  test('re-seeding is idempotent', () async {
    await seedFoodDatabase(db, csv);
    await seedFoodDatabase(db, csv);
    expect(await db.foodItemCount(), 320);
  });
}
