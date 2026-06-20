import 'package:csv/csv.dart';
import 'package:drift/drift.dart';

import 'database.dart';

/// Russian names for the Turkmen categories in the seed CSV (the CSV only
/// carries `category_tk`).
const _categoryRu = <String, String>{
  'Milli tagamlar': 'Национальные блюда',
  'Çorbalar': 'Супы',
  'Hamyr işler': 'Выпечка',
  'Süýt önümleri': 'Молочные продукты',
  'Ýumurtga önümleri': 'Яичные продукты',
  'Içgiler': 'Напитки',
  'Miweler': 'Фрукты',
  'Hozlar we çigitler': 'Орехи и семечки',
  'Gök-bakja': 'Овощи',
  'Esasy önümler': 'Основные продукты',
  'Et önümleri': 'Мясные продукты',
  'Salatlar': 'Салаты',
  'Çalt tagamlar': 'Фастфуд',
  'Süýjülik': 'Сладости',
  'Goşundylar': 'Приправы',
  'Paketli önümler': 'Пакетированные продукты',
};

// CSV column indices.
const _id = 0,
    _nameTk = 1,
    _nameRu = 2,
    _categoryTk = 3,
    _portionTk = 4,
    _portionRu = 5,
    _grams = 6,
    _kcal = 7,
    _carb = 8,
    _protein = 9,
    _fat = 10,
    _servingMeasure = 12,
    _sourceType = 19,
    _confidence = 20,
    _needsVerify = 21;

class SeedData {
  SeedData(this.categories, this.foods);
  final List<FoodCategoriesCompanion> categories;
  final List<FoodItemsCompanion> foods;
}

/// Pure parse step — no Flutter/db dependencies, so it is unit-testable.
SeedData parseSeedCsv(String csv) {
  final rows = Csv(fieldDelimiter: ',', autoDetect: false).decode(csv);

  // Build category ids in first-seen order.
  final categoryIds = <String, int>{};
  final categories = <FoodCategoriesCompanion>[];
  final foods = <FoodItemsCompanion>[];

  for (var i = 1; i < rows.length; i++) {
    final r = rows[i];
    if (r.length <= _needsVerify) continue;
    final catTk = r[_categoryTk].toString().trim();
    final catId = categoryIds.putIfAbsent(catTk, () {
      final id = categories.length + 1;
      categories.add(FoodCategoriesCompanion.insert(
        id: Value(id),
        nameTk: catTk,
        nameRu: _categoryRu[catTk] ?? catTk,
        sortOrder: Value(id),
      ));
      return id;
    });

    double num(int idx) => double.tryParse(r[idx].toString().trim()) ?? 0;

    foods.add(FoodItemsCompanion.insert(
      id: Value(int.parse(r[_id].toString().trim())),
      nameTk: r[_nameTk].toString().trim(),
      nameRu: r[_nameRu].toString().trim(),
      categoryId: catId,
      portionTk: r[_portionTk].toString().trim(),
      portionRu: r[_portionRu].toString().trim(),
      grams: num(_grams),
      kcal: num(_kcal),
      carbG: num(_carb),
      proteinG: num(_protein),
      fatG: num(_fat),
      servingMeasure: Value(r[_servingMeasure].toString().trim()),
      sourceType: Value(r[_sourceType].toString().trim()),
      confidence: Value(r[_confidence].toString().trim()),
      needsLocalVerification:
          Value(r[_needsVerify].toString().trim().toLowerCase() == 'yes'),
    ));
  }

  return SeedData(categories, foods);
}

/// Idempotently seeds the food database from CSV text. Safe to call on every
/// launch — it only writes when the food table is empty.
Future<void> seedFoodDatabase(AppDatabase db, String csv) async {
  if (await db.foodItemCount() > 0) return;
  final data = parseSeedCsv(csv);
  await db.batch((b) {
    b.insertAll(db.foodCategories, data.categories);
    b.insertAll(db.foodItems, data.foods);
  });
}
