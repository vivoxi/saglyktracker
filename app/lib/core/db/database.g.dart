// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $FoodCategoriesTable extends FoodCategories
    with TableInfo<$FoodCategoriesTable, FoodCategory> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodCategoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameTkMeta = const VerificationMeta('nameTk');
  @override
  late final GeneratedColumn<String> nameTk = GeneratedColumn<String>(
    'name_tk',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameRuMeta = const VerificationMeta('nameRu');
  @override
  late final GeneratedColumn<String> nameRu = GeneratedColumn<String>(
    'name_ru',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sortOrderMeta = const VerificationMeta(
    'sortOrder',
  );
  @override
  late final GeneratedColumn<int> sortOrder = GeneratedColumn<int>(
    'sort_order',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [id, nameTk, nameRu, sortOrder];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'food_categories';
  @override
  VerificationContext validateIntegrity(
    Insertable<FoodCategory> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name_tk')) {
      context.handle(
        _nameTkMeta,
        nameTk.isAcceptableOrUnknown(data['name_tk']!, _nameTkMeta),
      );
    } else if (isInserting) {
      context.missing(_nameTkMeta);
    }
    if (data.containsKey('name_ru')) {
      context.handle(
        _nameRuMeta,
        nameRu.isAcceptableOrUnknown(data['name_ru']!, _nameRuMeta),
      );
    } else if (isInserting) {
      context.missing(_nameRuMeta);
    }
    if (data.containsKey('sort_order')) {
      context.handle(
        _sortOrderMeta,
        sortOrder.isAcceptableOrUnknown(data['sort_order']!, _sortOrderMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodCategory map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodCategory(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nameTk: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_tk'],
      )!,
      nameRu: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ru'],
      )!,
      sortOrder: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sort_order'],
      )!,
    );
  }

  @override
  $FoodCategoriesTable createAlias(String alias) {
    return $FoodCategoriesTable(attachedDatabase, alias);
  }
}

class FoodCategory extends DataClass implements Insertable<FoodCategory> {
  final int id;
  final String nameTk;
  final String nameRu;
  final int sortOrder;
  const FoodCategory({
    required this.id,
    required this.nameTk,
    required this.nameRu,
    required this.sortOrder,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name_tk'] = Variable<String>(nameTk);
    map['name_ru'] = Variable<String>(nameRu);
    map['sort_order'] = Variable<int>(sortOrder);
    return map;
  }

  FoodCategoriesCompanion toCompanion(bool nullToAbsent) {
    return FoodCategoriesCompanion(
      id: Value(id),
      nameTk: Value(nameTk),
      nameRu: Value(nameRu),
      sortOrder: Value(sortOrder),
    );
  }

  factory FoodCategory.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodCategory(
      id: serializer.fromJson<int>(json['id']),
      nameTk: serializer.fromJson<String>(json['nameTk']),
      nameRu: serializer.fromJson<String>(json['nameRu']),
      sortOrder: serializer.fromJson<int>(json['sortOrder']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nameTk': serializer.toJson<String>(nameTk),
      'nameRu': serializer.toJson<String>(nameRu),
      'sortOrder': serializer.toJson<int>(sortOrder),
    };
  }

  FoodCategory copyWith({
    int? id,
    String? nameTk,
    String? nameRu,
    int? sortOrder,
  }) => FoodCategory(
    id: id ?? this.id,
    nameTk: nameTk ?? this.nameTk,
    nameRu: nameRu ?? this.nameRu,
    sortOrder: sortOrder ?? this.sortOrder,
  );
  FoodCategory copyWithCompanion(FoodCategoriesCompanion data) {
    return FoodCategory(
      id: data.id.present ? data.id.value : this.id,
      nameTk: data.nameTk.present ? data.nameTk.value : this.nameTk,
      nameRu: data.nameRu.present ? data.nameRu.value : this.nameRu,
      sortOrder: data.sortOrder.present ? data.sortOrder.value : this.sortOrder,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodCategory(')
          ..write('id: $id, ')
          ..write('nameTk: $nameTk, ')
          ..write('nameRu: $nameRu, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, nameTk, nameRu, sortOrder);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodCategory &&
          other.id == this.id &&
          other.nameTk == this.nameTk &&
          other.nameRu == this.nameRu &&
          other.sortOrder == this.sortOrder);
}

class FoodCategoriesCompanion extends UpdateCompanion<FoodCategory> {
  final Value<int> id;
  final Value<String> nameTk;
  final Value<String> nameRu;
  final Value<int> sortOrder;
  const FoodCategoriesCompanion({
    this.id = const Value.absent(),
    this.nameTk = const Value.absent(),
    this.nameRu = const Value.absent(),
    this.sortOrder = const Value.absent(),
  });
  FoodCategoriesCompanion.insert({
    this.id = const Value.absent(),
    required String nameTk,
    required String nameRu,
    this.sortOrder = const Value.absent(),
  }) : nameTk = Value(nameTk),
       nameRu = Value(nameRu);
  static Insertable<FoodCategory> custom({
    Expression<int>? id,
    Expression<String>? nameTk,
    Expression<String>? nameRu,
    Expression<int>? sortOrder,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nameTk != null) 'name_tk': nameTk,
      if (nameRu != null) 'name_ru': nameRu,
      if (sortOrder != null) 'sort_order': sortOrder,
    });
  }

  FoodCategoriesCompanion copyWith({
    Value<int>? id,
    Value<String>? nameTk,
    Value<String>? nameRu,
    Value<int>? sortOrder,
  }) {
    return FoodCategoriesCompanion(
      id: id ?? this.id,
      nameTk: nameTk ?? this.nameTk,
      nameRu: nameRu ?? this.nameRu,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nameTk.present) {
      map['name_tk'] = Variable<String>(nameTk.value);
    }
    if (nameRu.present) {
      map['name_ru'] = Variable<String>(nameRu.value);
    }
    if (sortOrder.present) {
      map['sort_order'] = Variable<int>(sortOrder.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodCategoriesCompanion(')
          ..write('id: $id, ')
          ..write('nameTk: $nameTk, ')
          ..write('nameRu: $nameRu, ')
          ..write('sortOrder: $sortOrder')
          ..write(')'))
        .toString();
  }
}

class $FoodItemsTable extends FoodItems
    with TableInfo<$FoodItemsTable, FoodItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameTkMeta = const VerificationMeta('nameTk');
  @override
  late final GeneratedColumn<String> nameTk = GeneratedColumn<String>(
    'name_tk',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameRuMeta = const VerificationMeta('nameRu');
  @override
  late final GeneratedColumn<String> nameRu = GeneratedColumn<String>(
    'name_ru',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _categoryIdMeta = const VerificationMeta(
    'categoryId',
  );
  @override
  late final GeneratedColumn<int> categoryId = GeneratedColumn<int>(
    'category_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES food_categories (id)',
    ),
  );
  static const VerificationMeta _portionTkMeta = const VerificationMeta(
    'portionTk',
  );
  @override
  late final GeneratedColumn<String> portionTk = GeneratedColumn<String>(
    'portion_tk',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _portionRuMeta = const VerificationMeta(
    'portionRu',
  );
  @override
  late final GeneratedColumn<String> portionRu = GeneratedColumn<String>(
    'portion_ru',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gramsMeta = const VerificationMeta('grams');
  @override
  late final GeneratedColumn<double> grams = GeneratedColumn<double>(
    'grams',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kcalMeta = const VerificationMeta('kcal');
  @override
  late final GeneratedColumn<double> kcal = GeneratedColumn<double>(
    'kcal',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _carbGMeta = const VerificationMeta('carbG');
  @override
  late final GeneratedColumn<double> carbG = GeneratedColumn<double>(
    'carb_g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _proteinGMeta = const VerificationMeta(
    'proteinG',
  );
  @override
  late final GeneratedColumn<double> proteinG = GeneratedColumn<double>(
    'protein_g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fatGMeta = const VerificationMeta('fatG');
  @override
  late final GeneratedColumn<double> fatG = GeneratedColumn<double>(
    'fat_g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _servingMeasureMeta = const VerificationMeta(
    'servingMeasure',
  );
  @override
  late final GeneratedColumn<String> servingMeasure = GeneratedColumn<String>(
    'serving_measure',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('g'),
  );
  static const VerificationMeta _sourceTypeMeta = const VerificationMeta(
    'sourceType',
  );
  @override
  late final GeneratedColumn<String> sourceType = GeneratedColumn<String>(
    'source_type',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _confidenceMeta = const VerificationMeta(
    'confidence',
  );
  @override
  late final GeneratedColumn<String> confidence = GeneratedColumn<String>(
    'confidence',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _needsLocalVerificationMeta =
      const VerificationMeta('needsLocalVerification');
  @override
  late final GeneratedColumn<bool> needsLocalVerification =
      GeneratedColumn<bool>(
        'needs_local_verification',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("needs_local_verification" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _datasetVersionMeta = const VerificationMeta(
    'datasetVersion',
  );
  @override
  late final GeneratedColumn<int> datasetVersion = GeneratedColumn<int>(
    'dataset_version',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _activeMeta = const VerificationMeta('active');
  @override
  late final GeneratedColumn<bool> active = GeneratedColumn<bool>(
    'active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nameTk,
    nameRu,
    categoryId,
    portionTk,
    portionRu,
    grams,
    kcal,
    carbG,
    proteinG,
    fatG,
    servingMeasure,
    sourceType,
    confidence,
    needsLocalVerification,
    datasetVersion,
    active,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'food_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<FoodItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('name_tk')) {
      context.handle(
        _nameTkMeta,
        nameTk.isAcceptableOrUnknown(data['name_tk']!, _nameTkMeta),
      );
    } else if (isInserting) {
      context.missing(_nameTkMeta);
    }
    if (data.containsKey('name_ru')) {
      context.handle(
        _nameRuMeta,
        nameRu.isAcceptableOrUnknown(data['name_ru']!, _nameRuMeta),
      );
    } else if (isInserting) {
      context.missing(_nameRuMeta);
    }
    if (data.containsKey('category_id')) {
      context.handle(
        _categoryIdMeta,
        categoryId.isAcceptableOrUnknown(data['category_id']!, _categoryIdMeta),
      );
    } else if (isInserting) {
      context.missing(_categoryIdMeta);
    }
    if (data.containsKey('portion_tk')) {
      context.handle(
        _portionTkMeta,
        portionTk.isAcceptableOrUnknown(data['portion_tk']!, _portionTkMeta),
      );
    } else if (isInserting) {
      context.missing(_portionTkMeta);
    }
    if (data.containsKey('portion_ru')) {
      context.handle(
        _portionRuMeta,
        portionRu.isAcceptableOrUnknown(data['portion_ru']!, _portionRuMeta),
      );
    } else if (isInserting) {
      context.missing(_portionRuMeta);
    }
    if (data.containsKey('grams')) {
      context.handle(
        _gramsMeta,
        grams.isAcceptableOrUnknown(data['grams']!, _gramsMeta),
      );
    } else if (isInserting) {
      context.missing(_gramsMeta);
    }
    if (data.containsKey('kcal')) {
      context.handle(
        _kcalMeta,
        kcal.isAcceptableOrUnknown(data['kcal']!, _kcalMeta),
      );
    } else if (isInserting) {
      context.missing(_kcalMeta);
    }
    if (data.containsKey('carb_g')) {
      context.handle(
        _carbGMeta,
        carbG.isAcceptableOrUnknown(data['carb_g']!, _carbGMeta),
      );
    } else if (isInserting) {
      context.missing(_carbGMeta);
    }
    if (data.containsKey('protein_g')) {
      context.handle(
        _proteinGMeta,
        proteinG.isAcceptableOrUnknown(data['protein_g']!, _proteinGMeta),
      );
    } else if (isInserting) {
      context.missing(_proteinGMeta);
    }
    if (data.containsKey('fat_g')) {
      context.handle(
        _fatGMeta,
        fatG.isAcceptableOrUnknown(data['fat_g']!, _fatGMeta),
      );
    } else if (isInserting) {
      context.missing(_fatGMeta);
    }
    if (data.containsKey('serving_measure')) {
      context.handle(
        _servingMeasureMeta,
        servingMeasure.isAcceptableOrUnknown(
          data['serving_measure']!,
          _servingMeasureMeta,
        ),
      );
    }
    if (data.containsKey('source_type')) {
      context.handle(
        _sourceTypeMeta,
        sourceType.isAcceptableOrUnknown(data['source_type']!, _sourceTypeMeta),
      );
    }
    if (data.containsKey('confidence')) {
      context.handle(
        _confidenceMeta,
        confidence.isAcceptableOrUnknown(data['confidence']!, _confidenceMeta),
      );
    }
    if (data.containsKey('needs_local_verification')) {
      context.handle(
        _needsLocalVerificationMeta,
        needsLocalVerification.isAcceptableOrUnknown(
          data['needs_local_verification']!,
          _needsLocalVerificationMeta,
        ),
      );
    }
    if (data.containsKey('dataset_version')) {
      context.handle(
        _datasetVersionMeta,
        datasetVersion.isAcceptableOrUnknown(
          data['dataset_version']!,
          _datasetVersionMeta,
        ),
      );
    }
    if (data.containsKey('active')) {
      context.handle(
        _activeMeta,
        active.isAcceptableOrUnknown(data['active']!, _activeMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodItem(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      nameTk: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_tk'],
      )!,
      nameRu: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ru'],
      )!,
      categoryId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}category_id'],
      )!,
      portionTk: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}portion_tk'],
      )!,
      portionRu: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}portion_ru'],
      )!,
      grams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}grams'],
      )!,
      kcal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kcal'],
      )!,
      carbG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carb_g'],
      )!,
      proteinG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein_g'],
      )!,
      fatG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat_g'],
      )!,
      servingMeasure: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}serving_measure'],
      )!,
      sourceType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}source_type'],
      ),
      confidence: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}confidence'],
      ),
      needsLocalVerification: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}needs_local_verification'],
      )!,
      datasetVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}dataset_version'],
      )!,
      active: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}active'],
      )!,
    );
  }

  @override
  $FoodItemsTable createAlias(String alias) {
    return $FoodItemsTable(attachedDatabase, alias);
  }
}

class FoodItem extends DataClass implements Insertable<FoodItem> {
  final int id;
  final String nameTk;
  final String nameRu;
  final int categoryId;
  final String portionTk;
  final String portionRu;
  final double grams;
  final double kcal;
  final double carbG;
  final double proteinG;
  final double fatG;
  final String servingMeasure;
  final String? sourceType;
  final String? confidence;
  final bool needsLocalVerification;
  final int datasetVersion;
  final bool active;
  const FoodItem({
    required this.id,
    required this.nameTk,
    required this.nameRu,
    required this.categoryId,
    required this.portionTk,
    required this.portionRu,
    required this.grams,
    required this.kcal,
    required this.carbG,
    required this.proteinG,
    required this.fatG,
    required this.servingMeasure,
    this.sourceType,
    this.confidence,
    required this.needsLocalVerification,
    required this.datasetVersion,
    required this.active,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['name_tk'] = Variable<String>(nameTk);
    map['name_ru'] = Variable<String>(nameRu);
    map['category_id'] = Variable<int>(categoryId);
    map['portion_tk'] = Variable<String>(portionTk);
    map['portion_ru'] = Variable<String>(portionRu);
    map['grams'] = Variable<double>(grams);
    map['kcal'] = Variable<double>(kcal);
    map['carb_g'] = Variable<double>(carbG);
    map['protein_g'] = Variable<double>(proteinG);
    map['fat_g'] = Variable<double>(fatG);
    map['serving_measure'] = Variable<String>(servingMeasure);
    if (!nullToAbsent || sourceType != null) {
      map['source_type'] = Variable<String>(sourceType);
    }
    if (!nullToAbsent || confidence != null) {
      map['confidence'] = Variable<String>(confidence);
    }
    map['needs_local_verification'] = Variable<bool>(needsLocalVerification);
    map['dataset_version'] = Variable<int>(datasetVersion);
    map['active'] = Variable<bool>(active);
    return map;
  }

  FoodItemsCompanion toCompanion(bool nullToAbsent) {
    return FoodItemsCompanion(
      id: Value(id),
      nameTk: Value(nameTk),
      nameRu: Value(nameRu),
      categoryId: Value(categoryId),
      portionTk: Value(portionTk),
      portionRu: Value(portionRu),
      grams: Value(grams),
      kcal: Value(kcal),
      carbG: Value(carbG),
      proteinG: Value(proteinG),
      fatG: Value(fatG),
      servingMeasure: Value(servingMeasure),
      sourceType: sourceType == null && nullToAbsent
          ? const Value.absent()
          : Value(sourceType),
      confidence: confidence == null && nullToAbsent
          ? const Value.absent()
          : Value(confidence),
      needsLocalVerification: Value(needsLocalVerification),
      datasetVersion: Value(datasetVersion),
      active: Value(active),
    );
  }

  factory FoodItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodItem(
      id: serializer.fromJson<int>(json['id']),
      nameTk: serializer.fromJson<String>(json['nameTk']),
      nameRu: serializer.fromJson<String>(json['nameRu']),
      categoryId: serializer.fromJson<int>(json['categoryId']),
      portionTk: serializer.fromJson<String>(json['portionTk']),
      portionRu: serializer.fromJson<String>(json['portionRu']),
      grams: serializer.fromJson<double>(json['grams']),
      kcal: serializer.fromJson<double>(json['kcal']),
      carbG: serializer.fromJson<double>(json['carbG']),
      proteinG: serializer.fromJson<double>(json['proteinG']),
      fatG: serializer.fromJson<double>(json['fatG']),
      servingMeasure: serializer.fromJson<String>(json['servingMeasure']),
      sourceType: serializer.fromJson<String?>(json['sourceType']),
      confidence: serializer.fromJson<String?>(json['confidence']),
      needsLocalVerification: serializer.fromJson<bool>(
        json['needsLocalVerification'],
      ),
      datasetVersion: serializer.fromJson<int>(json['datasetVersion']),
      active: serializer.fromJson<bool>(json['active']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'nameTk': serializer.toJson<String>(nameTk),
      'nameRu': serializer.toJson<String>(nameRu),
      'categoryId': serializer.toJson<int>(categoryId),
      'portionTk': serializer.toJson<String>(portionTk),
      'portionRu': serializer.toJson<String>(portionRu),
      'grams': serializer.toJson<double>(grams),
      'kcal': serializer.toJson<double>(kcal),
      'carbG': serializer.toJson<double>(carbG),
      'proteinG': serializer.toJson<double>(proteinG),
      'fatG': serializer.toJson<double>(fatG),
      'servingMeasure': serializer.toJson<String>(servingMeasure),
      'sourceType': serializer.toJson<String?>(sourceType),
      'confidence': serializer.toJson<String?>(confidence),
      'needsLocalVerification': serializer.toJson<bool>(needsLocalVerification),
      'datasetVersion': serializer.toJson<int>(datasetVersion),
      'active': serializer.toJson<bool>(active),
    };
  }

  FoodItem copyWith({
    int? id,
    String? nameTk,
    String? nameRu,
    int? categoryId,
    String? portionTk,
    String? portionRu,
    double? grams,
    double? kcal,
    double? carbG,
    double? proteinG,
    double? fatG,
    String? servingMeasure,
    Value<String?> sourceType = const Value.absent(),
    Value<String?> confidence = const Value.absent(),
    bool? needsLocalVerification,
    int? datasetVersion,
    bool? active,
  }) => FoodItem(
    id: id ?? this.id,
    nameTk: nameTk ?? this.nameTk,
    nameRu: nameRu ?? this.nameRu,
    categoryId: categoryId ?? this.categoryId,
    portionTk: portionTk ?? this.portionTk,
    portionRu: portionRu ?? this.portionRu,
    grams: grams ?? this.grams,
    kcal: kcal ?? this.kcal,
    carbG: carbG ?? this.carbG,
    proteinG: proteinG ?? this.proteinG,
    fatG: fatG ?? this.fatG,
    servingMeasure: servingMeasure ?? this.servingMeasure,
    sourceType: sourceType.present ? sourceType.value : this.sourceType,
    confidence: confidence.present ? confidence.value : this.confidence,
    needsLocalVerification:
        needsLocalVerification ?? this.needsLocalVerification,
    datasetVersion: datasetVersion ?? this.datasetVersion,
    active: active ?? this.active,
  );
  FoodItem copyWithCompanion(FoodItemsCompanion data) {
    return FoodItem(
      id: data.id.present ? data.id.value : this.id,
      nameTk: data.nameTk.present ? data.nameTk.value : this.nameTk,
      nameRu: data.nameRu.present ? data.nameRu.value : this.nameRu,
      categoryId: data.categoryId.present
          ? data.categoryId.value
          : this.categoryId,
      portionTk: data.portionTk.present ? data.portionTk.value : this.portionTk,
      portionRu: data.portionRu.present ? data.portionRu.value : this.portionRu,
      grams: data.grams.present ? data.grams.value : this.grams,
      kcal: data.kcal.present ? data.kcal.value : this.kcal,
      carbG: data.carbG.present ? data.carbG.value : this.carbG,
      proteinG: data.proteinG.present ? data.proteinG.value : this.proteinG,
      fatG: data.fatG.present ? data.fatG.value : this.fatG,
      servingMeasure: data.servingMeasure.present
          ? data.servingMeasure.value
          : this.servingMeasure,
      sourceType: data.sourceType.present
          ? data.sourceType.value
          : this.sourceType,
      confidence: data.confidence.present
          ? data.confidence.value
          : this.confidence,
      needsLocalVerification: data.needsLocalVerification.present
          ? data.needsLocalVerification.value
          : this.needsLocalVerification,
      datasetVersion: data.datasetVersion.present
          ? data.datasetVersion.value
          : this.datasetVersion,
      active: data.active.present ? data.active.value : this.active,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodItem(')
          ..write('id: $id, ')
          ..write('nameTk: $nameTk, ')
          ..write('nameRu: $nameRu, ')
          ..write('categoryId: $categoryId, ')
          ..write('portionTk: $portionTk, ')
          ..write('portionRu: $portionRu, ')
          ..write('grams: $grams, ')
          ..write('kcal: $kcal, ')
          ..write('carbG: $carbG, ')
          ..write('proteinG: $proteinG, ')
          ..write('fatG: $fatG, ')
          ..write('servingMeasure: $servingMeasure, ')
          ..write('sourceType: $sourceType, ')
          ..write('confidence: $confidence, ')
          ..write('needsLocalVerification: $needsLocalVerification, ')
          ..write('datasetVersion: $datasetVersion, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nameTk,
    nameRu,
    categoryId,
    portionTk,
    portionRu,
    grams,
    kcal,
    carbG,
    proteinG,
    fatG,
    servingMeasure,
    sourceType,
    confidence,
    needsLocalVerification,
    datasetVersion,
    active,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodItem &&
          other.id == this.id &&
          other.nameTk == this.nameTk &&
          other.nameRu == this.nameRu &&
          other.categoryId == this.categoryId &&
          other.portionTk == this.portionTk &&
          other.portionRu == this.portionRu &&
          other.grams == this.grams &&
          other.kcal == this.kcal &&
          other.carbG == this.carbG &&
          other.proteinG == this.proteinG &&
          other.fatG == this.fatG &&
          other.servingMeasure == this.servingMeasure &&
          other.sourceType == this.sourceType &&
          other.confidence == this.confidence &&
          other.needsLocalVerification == this.needsLocalVerification &&
          other.datasetVersion == this.datasetVersion &&
          other.active == this.active);
}

class FoodItemsCompanion extends UpdateCompanion<FoodItem> {
  final Value<int> id;
  final Value<String> nameTk;
  final Value<String> nameRu;
  final Value<int> categoryId;
  final Value<String> portionTk;
  final Value<String> portionRu;
  final Value<double> grams;
  final Value<double> kcal;
  final Value<double> carbG;
  final Value<double> proteinG;
  final Value<double> fatG;
  final Value<String> servingMeasure;
  final Value<String?> sourceType;
  final Value<String?> confidence;
  final Value<bool> needsLocalVerification;
  final Value<int> datasetVersion;
  final Value<bool> active;
  const FoodItemsCompanion({
    this.id = const Value.absent(),
    this.nameTk = const Value.absent(),
    this.nameRu = const Value.absent(),
    this.categoryId = const Value.absent(),
    this.portionTk = const Value.absent(),
    this.portionRu = const Value.absent(),
    this.grams = const Value.absent(),
    this.kcal = const Value.absent(),
    this.carbG = const Value.absent(),
    this.proteinG = const Value.absent(),
    this.fatG = const Value.absent(),
    this.servingMeasure = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.confidence = const Value.absent(),
    this.needsLocalVerification = const Value.absent(),
    this.datasetVersion = const Value.absent(),
    this.active = const Value.absent(),
  });
  FoodItemsCompanion.insert({
    this.id = const Value.absent(),
    required String nameTk,
    required String nameRu,
    required int categoryId,
    required String portionTk,
    required String portionRu,
    required double grams,
    required double kcal,
    required double carbG,
    required double proteinG,
    required double fatG,
    this.servingMeasure = const Value.absent(),
    this.sourceType = const Value.absent(),
    this.confidence = const Value.absent(),
    this.needsLocalVerification = const Value.absent(),
    this.datasetVersion = const Value.absent(),
    this.active = const Value.absent(),
  }) : nameTk = Value(nameTk),
       nameRu = Value(nameRu),
       categoryId = Value(categoryId),
       portionTk = Value(portionTk),
       portionRu = Value(portionRu),
       grams = Value(grams),
       kcal = Value(kcal),
       carbG = Value(carbG),
       proteinG = Value(proteinG),
       fatG = Value(fatG);
  static Insertable<FoodItem> custom({
    Expression<int>? id,
    Expression<String>? nameTk,
    Expression<String>? nameRu,
    Expression<int>? categoryId,
    Expression<String>? portionTk,
    Expression<String>? portionRu,
    Expression<double>? grams,
    Expression<double>? kcal,
    Expression<double>? carbG,
    Expression<double>? proteinG,
    Expression<double>? fatG,
    Expression<String>? servingMeasure,
    Expression<String>? sourceType,
    Expression<String>? confidence,
    Expression<bool>? needsLocalVerification,
    Expression<int>? datasetVersion,
    Expression<bool>? active,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nameTk != null) 'name_tk': nameTk,
      if (nameRu != null) 'name_ru': nameRu,
      if (categoryId != null) 'category_id': categoryId,
      if (portionTk != null) 'portion_tk': portionTk,
      if (portionRu != null) 'portion_ru': portionRu,
      if (grams != null) 'grams': grams,
      if (kcal != null) 'kcal': kcal,
      if (carbG != null) 'carb_g': carbG,
      if (proteinG != null) 'protein_g': proteinG,
      if (fatG != null) 'fat_g': fatG,
      if (servingMeasure != null) 'serving_measure': servingMeasure,
      if (sourceType != null) 'source_type': sourceType,
      if (confidence != null) 'confidence': confidence,
      if (needsLocalVerification != null)
        'needs_local_verification': needsLocalVerification,
      if (datasetVersion != null) 'dataset_version': datasetVersion,
      if (active != null) 'active': active,
    });
  }

  FoodItemsCompanion copyWith({
    Value<int>? id,
    Value<String>? nameTk,
    Value<String>? nameRu,
    Value<int>? categoryId,
    Value<String>? portionTk,
    Value<String>? portionRu,
    Value<double>? grams,
    Value<double>? kcal,
    Value<double>? carbG,
    Value<double>? proteinG,
    Value<double>? fatG,
    Value<String>? servingMeasure,
    Value<String?>? sourceType,
    Value<String?>? confidence,
    Value<bool>? needsLocalVerification,
    Value<int>? datasetVersion,
    Value<bool>? active,
  }) {
    return FoodItemsCompanion(
      id: id ?? this.id,
      nameTk: nameTk ?? this.nameTk,
      nameRu: nameRu ?? this.nameRu,
      categoryId: categoryId ?? this.categoryId,
      portionTk: portionTk ?? this.portionTk,
      portionRu: portionRu ?? this.portionRu,
      grams: grams ?? this.grams,
      kcal: kcal ?? this.kcal,
      carbG: carbG ?? this.carbG,
      proteinG: proteinG ?? this.proteinG,
      fatG: fatG ?? this.fatG,
      servingMeasure: servingMeasure ?? this.servingMeasure,
      sourceType: sourceType ?? this.sourceType,
      confidence: confidence ?? this.confidence,
      needsLocalVerification:
          needsLocalVerification ?? this.needsLocalVerification,
      datasetVersion: datasetVersion ?? this.datasetVersion,
      active: active ?? this.active,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (nameTk.present) {
      map['name_tk'] = Variable<String>(nameTk.value);
    }
    if (nameRu.present) {
      map['name_ru'] = Variable<String>(nameRu.value);
    }
    if (categoryId.present) {
      map['category_id'] = Variable<int>(categoryId.value);
    }
    if (portionTk.present) {
      map['portion_tk'] = Variable<String>(portionTk.value);
    }
    if (portionRu.present) {
      map['portion_ru'] = Variable<String>(portionRu.value);
    }
    if (grams.present) {
      map['grams'] = Variable<double>(grams.value);
    }
    if (kcal.present) {
      map['kcal'] = Variable<double>(kcal.value);
    }
    if (carbG.present) {
      map['carb_g'] = Variable<double>(carbG.value);
    }
    if (proteinG.present) {
      map['protein_g'] = Variable<double>(proteinG.value);
    }
    if (fatG.present) {
      map['fat_g'] = Variable<double>(fatG.value);
    }
    if (servingMeasure.present) {
      map['serving_measure'] = Variable<String>(servingMeasure.value);
    }
    if (sourceType.present) {
      map['source_type'] = Variable<String>(sourceType.value);
    }
    if (confidence.present) {
      map['confidence'] = Variable<String>(confidence.value);
    }
    if (needsLocalVerification.present) {
      map['needs_local_verification'] = Variable<bool>(
        needsLocalVerification.value,
      );
    }
    if (datasetVersion.present) {
      map['dataset_version'] = Variable<int>(datasetVersion.value);
    }
    if (active.present) {
      map['active'] = Variable<bool>(active.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodItemsCompanion(')
          ..write('id: $id, ')
          ..write('nameTk: $nameTk, ')
          ..write('nameRu: $nameRu, ')
          ..write('categoryId: $categoryId, ')
          ..write('portionTk: $portionTk, ')
          ..write('portionRu: $portionRu, ')
          ..write('grams: $grams, ')
          ..write('kcal: $kcal, ')
          ..write('carbG: $carbG, ')
          ..write('proteinG: $proteinG, ')
          ..write('fatG: $fatG, ')
          ..write('servingMeasure: $servingMeasure, ')
          ..write('sourceType: $sourceType, ')
          ..write('confidence: $confidence, ')
          ..write('needsLocalVerification: $needsLocalVerification, ')
          ..write('datasetVersion: $datasetVersion, ')
          ..write('active: $active')
          ..write(')'))
        .toString();
  }
}

class $CustomFoodsTable extends CustomFoods
    with TableInfo<$CustomFoodsTable, CustomFood> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CustomFoodsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameTkMeta = const VerificationMeta('nameTk');
  @override
  late final GeneratedColumn<String> nameTk = GeneratedColumn<String>(
    'name_tk',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameRuMeta = const VerificationMeta('nameRu');
  @override
  late final GeneratedColumn<String> nameRu = GeneratedColumn<String>(
    'name_ru',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _portionTkMeta = const VerificationMeta(
    'portionTk',
  );
  @override
  late final GeneratedColumn<String> portionTk = GeneratedColumn<String>(
    'portion_tk',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _portionRuMeta = const VerificationMeta(
    'portionRu',
  );
  @override
  late final GeneratedColumn<String> portionRu = GeneratedColumn<String>(
    'portion_ru',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gramsMeta = const VerificationMeta('grams');
  @override
  late final GeneratedColumn<double> grams = GeneratedColumn<double>(
    'grams',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kcalMeta = const VerificationMeta('kcal');
  @override
  late final GeneratedColumn<double> kcal = GeneratedColumn<double>(
    'kcal',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _carbGMeta = const VerificationMeta('carbG');
  @override
  late final GeneratedColumn<double> carbG = GeneratedColumn<double>(
    'carb_g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _proteinGMeta = const VerificationMeta(
    'proteinG',
  );
  @override
  late final GeneratedColumn<double> proteinG = GeneratedColumn<double>(
    'protein_g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fatGMeta = const VerificationMeta('fatG');
  @override
  late final GeneratedColumn<double> fatG = GeneratedColumn<double>(
    'fat_g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _archivedMeta = const VerificationMeta(
    'archived',
  );
  @override
  late final GeneratedColumn<bool> archived = GeneratedColumn<bool>(
    'archived',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("archived" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    nameTk,
    nameRu,
    portionTk,
    portionRu,
    grams,
    kcal,
    carbG,
    proteinG,
    fatG,
    createdAt,
    archived,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'custom_foods';
  @override
  VerificationContext validateIntegrity(
    Insertable<CustomFood> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name_tk')) {
      context.handle(
        _nameTkMeta,
        nameTk.isAcceptableOrUnknown(data['name_tk']!, _nameTkMeta),
      );
    } else if (isInserting) {
      context.missing(_nameTkMeta);
    }
    if (data.containsKey('name_ru')) {
      context.handle(
        _nameRuMeta,
        nameRu.isAcceptableOrUnknown(data['name_ru']!, _nameRuMeta),
      );
    } else if (isInserting) {
      context.missing(_nameRuMeta);
    }
    if (data.containsKey('portion_tk')) {
      context.handle(
        _portionTkMeta,
        portionTk.isAcceptableOrUnknown(data['portion_tk']!, _portionTkMeta),
      );
    } else if (isInserting) {
      context.missing(_portionTkMeta);
    }
    if (data.containsKey('portion_ru')) {
      context.handle(
        _portionRuMeta,
        portionRu.isAcceptableOrUnknown(data['portion_ru']!, _portionRuMeta),
      );
    } else if (isInserting) {
      context.missing(_portionRuMeta);
    }
    if (data.containsKey('grams')) {
      context.handle(
        _gramsMeta,
        grams.isAcceptableOrUnknown(data['grams']!, _gramsMeta),
      );
    } else if (isInserting) {
      context.missing(_gramsMeta);
    }
    if (data.containsKey('kcal')) {
      context.handle(
        _kcalMeta,
        kcal.isAcceptableOrUnknown(data['kcal']!, _kcalMeta),
      );
    } else if (isInserting) {
      context.missing(_kcalMeta);
    }
    if (data.containsKey('carb_g')) {
      context.handle(
        _carbGMeta,
        carbG.isAcceptableOrUnknown(data['carb_g']!, _carbGMeta),
      );
    } else if (isInserting) {
      context.missing(_carbGMeta);
    }
    if (data.containsKey('protein_g')) {
      context.handle(
        _proteinGMeta,
        proteinG.isAcceptableOrUnknown(data['protein_g']!, _proteinGMeta),
      );
    } else if (isInserting) {
      context.missing(_proteinGMeta);
    }
    if (data.containsKey('fat_g')) {
      context.handle(
        _fatGMeta,
        fatG.isAcceptableOrUnknown(data['fat_g']!, _fatGMeta),
      );
    } else if (isInserting) {
      context.missing(_fatGMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('archived')) {
      context.handle(
        _archivedMeta,
        archived.isAcceptableOrUnknown(data['archived']!, _archivedMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CustomFood map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CustomFood(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      nameTk: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_tk'],
      )!,
      nameRu: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ru'],
      )!,
      portionTk: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}portion_tk'],
      )!,
      portionRu: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}portion_ru'],
      )!,
      grams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}grams'],
      )!,
      kcal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kcal'],
      )!,
      carbG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carb_g'],
      )!,
      proteinG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein_g'],
      )!,
      fatG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat_g'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      archived: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}archived'],
      )!,
    );
  }

  @override
  $CustomFoodsTable createAlias(String alias) {
    return $CustomFoodsTable(attachedDatabase, alias);
  }
}

class CustomFood extends DataClass implements Insertable<CustomFood> {
  final String id;
  final String nameTk;
  final String nameRu;
  final String portionTk;
  final String portionRu;
  final double grams;
  final double kcal;
  final double carbG;
  final double proteinG;
  final double fatG;
  final DateTime createdAt;
  final bool archived;
  const CustomFood({
    required this.id,
    required this.nameTk,
    required this.nameRu,
    required this.portionTk,
    required this.portionRu,
    required this.grams,
    required this.kcal,
    required this.carbG,
    required this.proteinG,
    required this.fatG,
    required this.createdAt,
    required this.archived,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name_tk'] = Variable<String>(nameTk);
    map['name_ru'] = Variable<String>(nameRu);
    map['portion_tk'] = Variable<String>(portionTk);
    map['portion_ru'] = Variable<String>(portionRu);
    map['grams'] = Variable<double>(grams);
    map['kcal'] = Variable<double>(kcal);
    map['carb_g'] = Variable<double>(carbG);
    map['protein_g'] = Variable<double>(proteinG);
    map['fat_g'] = Variable<double>(fatG);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['archived'] = Variable<bool>(archived);
    return map;
  }

  CustomFoodsCompanion toCompanion(bool nullToAbsent) {
    return CustomFoodsCompanion(
      id: Value(id),
      nameTk: Value(nameTk),
      nameRu: Value(nameRu),
      portionTk: Value(portionTk),
      portionRu: Value(portionRu),
      grams: Value(grams),
      kcal: Value(kcal),
      carbG: Value(carbG),
      proteinG: Value(proteinG),
      fatG: Value(fatG),
      createdAt: Value(createdAt),
      archived: Value(archived),
    );
  }

  factory CustomFood.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CustomFood(
      id: serializer.fromJson<String>(json['id']),
      nameTk: serializer.fromJson<String>(json['nameTk']),
      nameRu: serializer.fromJson<String>(json['nameRu']),
      portionTk: serializer.fromJson<String>(json['portionTk']),
      portionRu: serializer.fromJson<String>(json['portionRu']),
      grams: serializer.fromJson<double>(json['grams']),
      kcal: serializer.fromJson<double>(json['kcal']),
      carbG: serializer.fromJson<double>(json['carbG']),
      proteinG: serializer.fromJson<double>(json['proteinG']),
      fatG: serializer.fromJson<double>(json['fatG']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      archived: serializer.fromJson<bool>(json['archived']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'nameTk': serializer.toJson<String>(nameTk),
      'nameRu': serializer.toJson<String>(nameRu),
      'portionTk': serializer.toJson<String>(portionTk),
      'portionRu': serializer.toJson<String>(portionRu),
      'grams': serializer.toJson<double>(grams),
      'kcal': serializer.toJson<double>(kcal),
      'carbG': serializer.toJson<double>(carbG),
      'proteinG': serializer.toJson<double>(proteinG),
      'fatG': serializer.toJson<double>(fatG),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'archived': serializer.toJson<bool>(archived),
    };
  }

  CustomFood copyWith({
    String? id,
    String? nameTk,
    String? nameRu,
    String? portionTk,
    String? portionRu,
    double? grams,
    double? kcal,
    double? carbG,
    double? proteinG,
    double? fatG,
    DateTime? createdAt,
    bool? archived,
  }) => CustomFood(
    id: id ?? this.id,
    nameTk: nameTk ?? this.nameTk,
    nameRu: nameRu ?? this.nameRu,
    portionTk: portionTk ?? this.portionTk,
    portionRu: portionRu ?? this.portionRu,
    grams: grams ?? this.grams,
    kcal: kcal ?? this.kcal,
    carbG: carbG ?? this.carbG,
    proteinG: proteinG ?? this.proteinG,
    fatG: fatG ?? this.fatG,
    createdAt: createdAt ?? this.createdAt,
    archived: archived ?? this.archived,
  );
  CustomFood copyWithCompanion(CustomFoodsCompanion data) {
    return CustomFood(
      id: data.id.present ? data.id.value : this.id,
      nameTk: data.nameTk.present ? data.nameTk.value : this.nameTk,
      nameRu: data.nameRu.present ? data.nameRu.value : this.nameRu,
      portionTk: data.portionTk.present ? data.portionTk.value : this.portionTk,
      portionRu: data.portionRu.present ? data.portionRu.value : this.portionRu,
      grams: data.grams.present ? data.grams.value : this.grams,
      kcal: data.kcal.present ? data.kcal.value : this.kcal,
      carbG: data.carbG.present ? data.carbG.value : this.carbG,
      proteinG: data.proteinG.present ? data.proteinG.value : this.proteinG,
      fatG: data.fatG.present ? data.fatG.value : this.fatG,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      archived: data.archived.present ? data.archived.value : this.archived,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CustomFood(')
          ..write('id: $id, ')
          ..write('nameTk: $nameTk, ')
          ..write('nameRu: $nameRu, ')
          ..write('portionTk: $portionTk, ')
          ..write('portionRu: $portionRu, ')
          ..write('grams: $grams, ')
          ..write('kcal: $kcal, ')
          ..write('carbG: $carbG, ')
          ..write('proteinG: $proteinG, ')
          ..write('fatG: $fatG, ')
          ..write('createdAt: $createdAt, ')
          ..write('archived: $archived')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    nameTk,
    nameRu,
    portionTk,
    portionRu,
    grams,
    kcal,
    carbG,
    proteinG,
    fatG,
    createdAt,
    archived,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CustomFood &&
          other.id == this.id &&
          other.nameTk == this.nameTk &&
          other.nameRu == this.nameRu &&
          other.portionTk == this.portionTk &&
          other.portionRu == this.portionRu &&
          other.grams == this.grams &&
          other.kcal == this.kcal &&
          other.carbG == this.carbG &&
          other.proteinG == this.proteinG &&
          other.fatG == this.fatG &&
          other.createdAt == this.createdAt &&
          other.archived == this.archived);
}

class CustomFoodsCompanion extends UpdateCompanion<CustomFood> {
  final Value<String> id;
  final Value<String> nameTk;
  final Value<String> nameRu;
  final Value<String> portionTk;
  final Value<String> portionRu;
  final Value<double> grams;
  final Value<double> kcal;
  final Value<double> carbG;
  final Value<double> proteinG;
  final Value<double> fatG;
  final Value<DateTime> createdAt;
  final Value<bool> archived;
  final Value<int> rowid;
  const CustomFoodsCompanion({
    this.id = const Value.absent(),
    this.nameTk = const Value.absent(),
    this.nameRu = const Value.absent(),
    this.portionTk = const Value.absent(),
    this.portionRu = const Value.absent(),
    this.grams = const Value.absent(),
    this.kcal = const Value.absent(),
    this.carbG = const Value.absent(),
    this.proteinG = const Value.absent(),
    this.fatG = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.archived = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CustomFoodsCompanion.insert({
    required String id,
    required String nameTk,
    required String nameRu,
    required String portionTk,
    required String portionRu,
    required double grams,
    required double kcal,
    required double carbG,
    required double proteinG,
    required double fatG,
    this.createdAt = const Value.absent(),
    this.archived = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       nameTk = Value(nameTk),
       nameRu = Value(nameRu),
       portionTk = Value(portionTk),
       portionRu = Value(portionRu),
       grams = Value(grams),
       kcal = Value(kcal),
       carbG = Value(carbG),
       proteinG = Value(proteinG),
       fatG = Value(fatG);
  static Insertable<CustomFood> custom({
    Expression<String>? id,
    Expression<String>? nameTk,
    Expression<String>? nameRu,
    Expression<String>? portionTk,
    Expression<String>? portionRu,
    Expression<double>? grams,
    Expression<double>? kcal,
    Expression<double>? carbG,
    Expression<double>? proteinG,
    Expression<double>? fatG,
    Expression<DateTime>? createdAt,
    Expression<bool>? archived,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (nameTk != null) 'name_tk': nameTk,
      if (nameRu != null) 'name_ru': nameRu,
      if (portionTk != null) 'portion_tk': portionTk,
      if (portionRu != null) 'portion_ru': portionRu,
      if (grams != null) 'grams': grams,
      if (kcal != null) 'kcal': kcal,
      if (carbG != null) 'carb_g': carbG,
      if (proteinG != null) 'protein_g': proteinG,
      if (fatG != null) 'fat_g': fatG,
      if (createdAt != null) 'created_at': createdAt,
      if (archived != null) 'archived': archived,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CustomFoodsCompanion copyWith({
    Value<String>? id,
    Value<String>? nameTk,
    Value<String>? nameRu,
    Value<String>? portionTk,
    Value<String>? portionRu,
    Value<double>? grams,
    Value<double>? kcal,
    Value<double>? carbG,
    Value<double>? proteinG,
    Value<double>? fatG,
    Value<DateTime>? createdAt,
    Value<bool>? archived,
    Value<int>? rowid,
  }) {
    return CustomFoodsCompanion(
      id: id ?? this.id,
      nameTk: nameTk ?? this.nameTk,
      nameRu: nameRu ?? this.nameRu,
      portionTk: portionTk ?? this.portionTk,
      portionRu: portionRu ?? this.portionRu,
      grams: grams ?? this.grams,
      kcal: kcal ?? this.kcal,
      carbG: carbG ?? this.carbG,
      proteinG: proteinG ?? this.proteinG,
      fatG: fatG ?? this.fatG,
      createdAt: createdAt ?? this.createdAt,
      archived: archived ?? this.archived,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (nameTk.present) {
      map['name_tk'] = Variable<String>(nameTk.value);
    }
    if (nameRu.present) {
      map['name_ru'] = Variable<String>(nameRu.value);
    }
    if (portionTk.present) {
      map['portion_tk'] = Variable<String>(portionTk.value);
    }
    if (portionRu.present) {
      map['portion_ru'] = Variable<String>(portionRu.value);
    }
    if (grams.present) {
      map['grams'] = Variable<double>(grams.value);
    }
    if (kcal.present) {
      map['kcal'] = Variable<double>(kcal.value);
    }
    if (carbG.present) {
      map['carb_g'] = Variable<double>(carbG.value);
    }
    if (proteinG.present) {
      map['protein_g'] = Variable<double>(proteinG.value);
    }
    if (fatG.present) {
      map['fat_g'] = Variable<double>(fatG.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (archived.present) {
      map['archived'] = Variable<bool>(archived.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CustomFoodsCompanion(')
          ..write('id: $id, ')
          ..write('nameTk: $nameTk, ')
          ..write('nameRu: $nameRu, ')
          ..write('portionTk: $portionTk, ')
          ..write('portionRu: $portionRu, ')
          ..write('grams: $grams, ')
          ..write('kcal: $kcal, ')
          ..write('carbG: $carbG, ')
          ..write('proteinG: $proteinG, ')
          ..write('fatG: $fatG, ')
          ..write('createdAt: $createdAt, ')
          ..write('archived: $archived, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FoodDiaryEntriesTable extends FoodDiaryEntries
    with TableInfo<$FoodDiaryEntriesTable, FoodDiaryEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodDiaryEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _refTypeMeta = const VerificationMeta(
    'refType',
  );
  @override
  late final GeneratedColumn<String> refType = GeneratedColumn<String>(
    'ref_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _refIdMeta = const VerificationMeta('refId');
  @override
  late final GeneratedColumn<String> refId = GeneratedColumn<String>(
    'ref_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _consumedAtMeta = const VerificationMeta(
    'consumedAt',
  );
  @override
  late final GeneratedColumn<DateTime> consumedAt = GeneratedColumn<DateTime>(
    'consumed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localDateMeta = const VerificationMeta(
    'localDate',
  );
  @override
  late final GeneratedColumn<String> localDate = GeneratedColumn<String>(
    'local_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _mealTypeMeta = const VerificationMeta(
    'mealType',
  );
  @override
  late final GeneratedColumn<String> mealType = GeneratedColumn<String>(
    'meal_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _quantityMeta = const VerificationMeta(
    'quantity',
  );
  @override
  late final GeneratedColumn<double> quantity = GeneratedColumn<double>(
    'quantity',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _gramsMeta = const VerificationMeta('grams');
  @override
  late final GeneratedColumn<double> grams = GeneratedColumn<double>(
    'grams',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kcalMeta = const VerificationMeta('kcal');
  @override
  late final GeneratedColumn<double> kcal = GeneratedColumn<double>(
    'kcal',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _carbGMeta = const VerificationMeta('carbG');
  @override
  late final GeneratedColumn<double> carbG = GeneratedColumn<double>(
    'carb_g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _proteinGMeta = const VerificationMeta(
    'proteinG',
  );
  @override
  late final GeneratedColumn<double> proteinG = GeneratedColumn<double>(
    'protein_g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fatGMeta = const VerificationMeta('fatG');
  @override
  late final GeneratedColumn<double> fatG = GeneratedColumn<double>(
    'fat_g',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameTkSnapshotMeta = const VerificationMeta(
    'nameTkSnapshot',
  );
  @override
  late final GeneratedColumn<String> nameTkSnapshot = GeneratedColumn<String>(
    'name_tk_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameRuSnapshotMeta = const VerificationMeta(
    'nameRuSnapshot',
  );
  @override
  late final GeneratedColumn<String> nameRuSnapshot = GeneratedColumn<String>(
    'name_ru_snapshot',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _portionTkSnapshotMeta = const VerificationMeta(
    'portionTkSnapshot',
  );
  @override
  late final GeneratedColumn<String> portionTkSnapshot =
      GeneratedColumn<String>(
        'portion_tk_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _portionRuSnapshotMeta = const VerificationMeta(
    'portionRuSnapshot',
  );
  @override
  late final GeneratedColumn<String> portionRuSnapshot =
      GeneratedColumn<String>(
        'portion_ru_snapshot',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    refType,
    refId,
    consumedAt,
    localDate,
    mealType,
    quantity,
    grams,
    kcal,
    carbG,
    proteinG,
    fatG,
    nameTkSnapshot,
    nameRuSnapshot,
    portionTkSnapshot,
    portionRuSnapshot,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'food_diary_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<FoodDiaryEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('ref_type')) {
      context.handle(
        _refTypeMeta,
        refType.isAcceptableOrUnknown(data['ref_type']!, _refTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_refTypeMeta);
    }
    if (data.containsKey('ref_id')) {
      context.handle(
        _refIdMeta,
        refId.isAcceptableOrUnknown(data['ref_id']!, _refIdMeta),
      );
    } else if (isInserting) {
      context.missing(_refIdMeta);
    }
    if (data.containsKey('consumed_at')) {
      context.handle(
        _consumedAtMeta,
        consumedAt.isAcceptableOrUnknown(data['consumed_at']!, _consumedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_consumedAtMeta);
    }
    if (data.containsKey('local_date')) {
      context.handle(
        _localDateMeta,
        localDate.isAcceptableOrUnknown(data['local_date']!, _localDateMeta),
      );
    } else if (isInserting) {
      context.missing(_localDateMeta);
    }
    if (data.containsKey('meal_type')) {
      context.handle(
        _mealTypeMeta,
        mealType.isAcceptableOrUnknown(data['meal_type']!, _mealTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_mealTypeMeta);
    }
    if (data.containsKey('quantity')) {
      context.handle(
        _quantityMeta,
        quantity.isAcceptableOrUnknown(data['quantity']!, _quantityMeta),
      );
    } else if (isInserting) {
      context.missing(_quantityMeta);
    }
    if (data.containsKey('grams')) {
      context.handle(
        _gramsMeta,
        grams.isAcceptableOrUnknown(data['grams']!, _gramsMeta),
      );
    } else if (isInserting) {
      context.missing(_gramsMeta);
    }
    if (data.containsKey('kcal')) {
      context.handle(
        _kcalMeta,
        kcal.isAcceptableOrUnknown(data['kcal']!, _kcalMeta),
      );
    } else if (isInserting) {
      context.missing(_kcalMeta);
    }
    if (data.containsKey('carb_g')) {
      context.handle(
        _carbGMeta,
        carbG.isAcceptableOrUnknown(data['carb_g']!, _carbGMeta),
      );
    } else if (isInserting) {
      context.missing(_carbGMeta);
    }
    if (data.containsKey('protein_g')) {
      context.handle(
        _proteinGMeta,
        proteinG.isAcceptableOrUnknown(data['protein_g']!, _proteinGMeta),
      );
    } else if (isInserting) {
      context.missing(_proteinGMeta);
    }
    if (data.containsKey('fat_g')) {
      context.handle(
        _fatGMeta,
        fatG.isAcceptableOrUnknown(data['fat_g']!, _fatGMeta),
      );
    } else if (isInserting) {
      context.missing(_fatGMeta);
    }
    if (data.containsKey('name_tk_snapshot')) {
      context.handle(
        _nameTkSnapshotMeta,
        nameTkSnapshot.isAcceptableOrUnknown(
          data['name_tk_snapshot']!,
          _nameTkSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nameTkSnapshotMeta);
    }
    if (data.containsKey('name_ru_snapshot')) {
      context.handle(
        _nameRuSnapshotMeta,
        nameRuSnapshot.isAcceptableOrUnknown(
          data['name_ru_snapshot']!,
          _nameRuSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_nameRuSnapshotMeta);
    }
    if (data.containsKey('portion_tk_snapshot')) {
      context.handle(
        _portionTkSnapshotMeta,
        portionTkSnapshot.isAcceptableOrUnknown(
          data['portion_tk_snapshot']!,
          _portionTkSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_portionTkSnapshotMeta);
    }
    if (data.containsKey('portion_ru_snapshot')) {
      context.handle(
        _portionRuSnapshotMeta,
        portionRuSnapshot.isAcceptableOrUnknown(
          data['portion_ru_snapshot']!,
          _portionRuSnapshotMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_portionRuSnapshotMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodDiaryEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodDiaryEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      refType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ref_type'],
      )!,
      refId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ref_id'],
      )!,
      consumedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}consumed_at'],
      )!,
      localDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date'],
      )!,
      mealType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}meal_type'],
      )!,
      quantity: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}quantity'],
      )!,
      grams: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}grams'],
      )!,
      kcal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kcal'],
      )!,
      carbG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}carb_g'],
      )!,
      proteinG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}protein_g'],
      )!,
      fatG: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}fat_g'],
      )!,
      nameTkSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_tk_snapshot'],
      )!,
      nameRuSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name_ru_snapshot'],
      )!,
      portionTkSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}portion_tk_snapshot'],
      )!,
      portionRuSnapshot: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}portion_ru_snapshot'],
      )!,
    );
  }

  @override
  $FoodDiaryEntriesTable createAlias(String alias) {
    return $FoodDiaryEntriesTable(attachedDatabase, alias);
  }
}

class FoodDiaryEntry extends DataClass implements Insertable<FoodDiaryEntry> {
  final String id;
  final String refType;
  final String refId;
  final DateTime consumedAt;
  final String localDate;
  final String mealType;
  final double quantity;
  final double grams;
  final double kcal;
  final double carbG;
  final double proteinG;
  final double fatG;
  final String nameTkSnapshot;
  final String nameRuSnapshot;
  final String portionTkSnapshot;
  final String portionRuSnapshot;
  const FoodDiaryEntry({
    required this.id,
    required this.refType,
    required this.refId,
    required this.consumedAt,
    required this.localDate,
    required this.mealType,
    required this.quantity,
    required this.grams,
    required this.kcal,
    required this.carbG,
    required this.proteinG,
    required this.fatG,
    required this.nameTkSnapshot,
    required this.nameRuSnapshot,
    required this.portionTkSnapshot,
    required this.portionRuSnapshot,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['ref_type'] = Variable<String>(refType);
    map['ref_id'] = Variable<String>(refId);
    map['consumed_at'] = Variable<DateTime>(consumedAt);
    map['local_date'] = Variable<String>(localDate);
    map['meal_type'] = Variable<String>(mealType);
    map['quantity'] = Variable<double>(quantity);
    map['grams'] = Variable<double>(grams);
    map['kcal'] = Variable<double>(kcal);
    map['carb_g'] = Variable<double>(carbG);
    map['protein_g'] = Variable<double>(proteinG);
    map['fat_g'] = Variable<double>(fatG);
    map['name_tk_snapshot'] = Variable<String>(nameTkSnapshot);
    map['name_ru_snapshot'] = Variable<String>(nameRuSnapshot);
    map['portion_tk_snapshot'] = Variable<String>(portionTkSnapshot);
    map['portion_ru_snapshot'] = Variable<String>(portionRuSnapshot);
    return map;
  }

  FoodDiaryEntriesCompanion toCompanion(bool nullToAbsent) {
    return FoodDiaryEntriesCompanion(
      id: Value(id),
      refType: Value(refType),
      refId: Value(refId),
      consumedAt: Value(consumedAt),
      localDate: Value(localDate),
      mealType: Value(mealType),
      quantity: Value(quantity),
      grams: Value(grams),
      kcal: Value(kcal),
      carbG: Value(carbG),
      proteinG: Value(proteinG),
      fatG: Value(fatG),
      nameTkSnapshot: Value(nameTkSnapshot),
      nameRuSnapshot: Value(nameRuSnapshot),
      portionTkSnapshot: Value(portionTkSnapshot),
      portionRuSnapshot: Value(portionRuSnapshot),
    );
  }

  factory FoodDiaryEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodDiaryEntry(
      id: serializer.fromJson<String>(json['id']),
      refType: serializer.fromJson<String>(json['refType']),
      refId: serializer.fromJson<String>(json['refId']),
      consumedAt: serializer.fromJson<DateTime>(json['consumedAt']),
      localDate: serializer.fromJson<String>(json['localDate']),
      mealType: serializer.fromJson<String>(json['mealType']),
      quantity: serializer.fromJson<double>(json['quantity']),
      grams: serializer.fromJson<double>(json['grams']),
      kcal: serializer.fromJson<double>(json['kcal']),
      carbG: serializer.fromJson<double>(json['carbG']),
      proteinG: serializer.fromJson<double>(json['proteinG']),
      fatG: serializer.fromJson<double>(json['fatG']),
      nameTkSnapshot: serializer.fromJson<String>(json['nameTkSnapshot']),
      nameRuSnapshot: serializer.fromJson<String>(json['nameRuSnapshot']),
      portionTkSnapshot: serializer.fromJson<String>(json['portionTkSnapshot']),
      portionRuSnapshot: serializer.fromJson<String>(json['portionRuSnapshot']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'refType': serializer.toJson<String>(refType),
      'refId': serializer.toJson<String>(refId),
      'consumedAt': serializer.toJson<DateTime>(consumedAt),
      'localDate': serializer.toJson<String>(localDate),
      'mealType': serializer.toJson<String>(mealType),
      'quantity': serializer.toJson<double>(quantity),
      'grams': serializer.toJson<double>(grams),
      'kcal': serializer.toJson<double>(kcal),
      'carbG': serializer.toJson<double>(carbG),
      'proteinG': serializer.toJson<double>(proteinG),
      'fatG': serializer.toJson<double>(fatG),
      'nameTkSnapshot': serializer.toJson<String>(nameTkSnapshot),
      'nameRuSnapshot': serializer.toJson<String>(nameRuSnapshot),
      'portionTkSnapshot': serializer.toJson<String>(portionTkSnapshot),
      'portionRuSnapshot': serializer.toJson<String>(portionRuSnapshot),
    };
  }

  FoodDiaryEntry copyWith({
    String? id,
    String? refType,
    String? refId,
    DateTime? consumedAt,
    String? localDate,
    String? mealType,
    double? quantity,
    double? grams,
    double? kcal,
    double? carbG,
    double? proteinG,
    double? fatG,
    String? nameTkSnapshot,
    String? nameRuSnapshot,
    String? portionTkSnapshot,
    String? portionRuSnapshot,
  }) => FoodDiaryEntry(
    id: id ?? this.id,
    refType: refType ?? this.refType,
    refId: refId ?? this.refId,
    consumedAt: consumedAt ?? this.consumedAt,
    localDate: localDate ?? this.localDate,
    mealType: mealType ?? this.mealType,
    quantity: quantity ?? this.quantity,
    grams: grams ?? this.grams,
    kcal: kcal ?? this.kcal,
    carbG: carbG ?? this.carbG,
    proteinG: proteinG ?? this.proteinG,
    fatG: fatG ?? this.fatG,
    nameTkSnapshot: nameTkSnapshot ?? this.nameTkSnapshot,
    nameRuSnapshot: nameRuSnapshot ?? this.nameRuSnapshot,
    portionTkSnapshot: portionTkSnapshot ?? this.portionTkSnapshot,
    portionRuSnapshot: portionRuSnapshot ?? this.portionRuSnapshot,
  );
  FoodDiaryEntry copyWithCompanion(FoodDiaryEntriesCompanion data) {
    return FoodDiaryEntry(
      id: data.id.present ? data.id.value : this.id,
      refType: data.refType.present ? data.refType.value : this.refType,
      refId: data.refId.present ? data.refId.value : this.refId,
      consumedAt: data.consumedAt.present
          ? data.consumedAt.value
          : this.consumedAt,
      localDate: data.localDate.present ? data.localDate.value : this.localDate,
      mealType: data.mealType.present ? data.mealType.value : this.mealType,
      quantity: data.quantity.present ? data.quantity.value : this.quantity,
      grams: data.grams.present ? data.grams.value : this.grams,
      kcal: data.kcal.present ? data.kcal.value : this.kcal,
      carbG: data.carbG.present ? data.carbG.value : this.carbG,
      proteinG: data.proteinG.present ? data.proteinG.value : this.proteinG,
      fatG: data.fatG.present ? data.fatG.value : this.fatG,
      nameTkSnapshot: data.nameTkSnapshot.present
          ? data.nameTkSnapshot.value
          : this.nameTkSnapshot,
      nameRuSnapshot: data.nameRuSnapshot.present
          ? data.nameRuSnapshot.value
          : this.nameRuSnapshot,
      portionTkSnapshot: data.portionTkSnapshot.present
          ? data.portionTkSnapshot.value
          : this.portionTkSnapshot,
      portionRuSnapshot: data.portionRuSnapshot.present
          ? data.portionRuSnapshot.value
          : this.portionRuSnapshot,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodDiaryEntry(')
          ..write('id: $id, ')
          ..write('refType: $refType, ')
          ..write('refId: $refId, ')
          ..write('consumedAt: $consumedAt, ')
          ..write('localDate: $localDate, ')
          ..write('mealType: $mealType, ')
          ..write('quantity: $quantity, ')
          ..write('grams: $grams, ')
          ..write('kcal: $kcal, ')
          ..write('carbG: $carbG, ')
          ..write('proteinG: $proteinG, ')
          ..write('fatG: $fatG, ')
          ..write('nameTkSnapshot: $nameTkSnapshot, ')
          ..write('nameRuSnapshot: $nameRuSnapshot, ')
          ..write('portionTkSnapshot: $portionTkSnapshot, ')
          ..write('portionRuSnapshot: $portionRuSnapshot')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    refType,
    refId,
    consumedAt,
    localDate,
    mealType,
    quantity,
    grams,
    kcal,
    carbG,
    proteinG,
    fatG,
    nameTkSnapshot,
    nameRuSnapshot,
    portionTkSnapshot,
    portionRuSnapshot,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodDiaryEntry &&
          other.id == this.id &&
          other.refType == this.refType &&
          other.refId == this.refId &&
          other.consumedAt == this.consumedAt &&
          other.localDate == this.localDate &&
          other.mealType == this.mealType &&
          other.quantity == this.quantity &&
          other.grams == this.grams &&
          other.kcal == this.kcal &&
          other.carbG == this.carbG &&
          other.proteinG == this.proteinG &&
          other.fatG == this.fatG &&
          other.nameTkSnapshot == this.nameTkSnapshot &&
          other.nameRuSnapshot == this.nameRuSnapshot &&
          other.portionTkSnapshot == this.portionTkSnapshot &&
          other.portionRuSnapshot == this.portionRuSnapshot);
}

class FoodDiaryEntriesCompanion extends UpdateCompanion<FoodDiaryEntry> {
  final Value<String> id;
  final Value<String> refType;
  final Value<String> refId;
  final Value<DateTime> consumedAt;
  final Value<String> localDate;
  final Value<String> mealType;
  final Value<double> quantity;
  final Value<double> grams;
  final Value<double> kcal;
  final Value<double> carbG;
  final Value<double> proteinG;
  final Value<double> fatG;
  final Value<String> nameTkSnapshot;
  final Value<String> nameRuSnapshot;
  final Value<String> portionTkSnapshot;
  final Value<String> portionRuSnapshot;
  final Value<int> rowid;
  const FoodDiaryEntriesCompanion({
    this.id = const Value.absent(),
    this.refType = const Value.absent(),
    this.refId = const Value.absent(),
    this.consumedAt = const Value.absent(),
    this.localDate = const Value.absent(),
    this.mealType = const Value.absent(),
    this.quantity = const Value.absent(),
    this.grams = const Value.absent(),
    this.kcal = const Value.absent(),
    this.carbG = const Value.absent(),
    this.proteinG = const Value.absent(),
    this.fatG = const Value.absent(),
    this.nameTkSnapshot = const Value.absent(),
    this.nameRuSnapshot = const Value.absent(),
    this.portionTkSnapshot = const Value.absent(),
    this.portionRuSnapshot = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FoodDiaryEntriesCompanion.insert({
    required String id,
    required String refType,
    required String refId,
    required DateTime consumedAt,
    required String localDate,
    required String mealType,
    required double quantity,
    required double grams,
    required double kcal,
    required double carbG,
    required double proteinG,
    required double fatG,
    required String nameTkSnapshot,
    required String nameRuSnapshot,
    required String portionTkSnapshot,
    required String portionRuSnapshot,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       refType = Value(refType),
       refId = Value(refId),
       consumedAt = Value(consumedAt),
       localDate = Value(localDate),
       mealType = Value(mealType),
       quantity = Value(quantity),
       grams = Value(grams),
       kcal = Value(kcal),
       carbG = Value(carbG),
       proteinG = Value(proteinG),
       fatG = Value(fatG),
       nameTkSnapshot = Value(nameTkSnapshot),
       nameRuSnapshot = Value(nameRuSnapshot),
       portionTkSnapshot = Value(portionTkSnapshot),
       portionRuSnapshot = Value(portionRuSnapshot);
  static Insertable<FoodDiaryEntry> custom({
    Expression<String>? id,
    Expression<String>? refType,
    Expression<String>? refId,
    Expression<DateTime>? consumedAt,
    Expression<String>? localDate,
    Expression<String>? mealType,
    Expression<double>? quantity,
    Expression<double>? grams,
    Expression<double>? kcal,
    Expression<double>? carbG,
    Expression<double>? proteinG,
    Expression<double>? fatG,
    Expression<String>? nameTkSnapshot,
    Expression<String>? nameRuSnapshot,
    Expression<String>? portionTkSnapshot,
    Expression<String>? portionRuSnapshot,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (refType != null) 'ref_type': refType,
      if (refId != null) 'ref_id': refId,
      if (consumedAt != null) 'consumed_at': consumedAt,
      if (localDate != null) 'local_date': localDate,
      if (mealType != null) 'meal_type': mealType,
      if (quantity != null) 'quantity': quantity,
      if (grams != null) 'grams': grams,
      if (kcal != null) 'kcal': kcal,
      if (carbG != null) 'carb_g': carbG,
      if (proteinG != null) 'protein_g': proteinG,
      if (fatG != null) 'fat_g': fatG,
      if (nameTkSnapshot != null) 'name_tk_snapshot': nameTkSnapshot,
      if (nameRuSnapshot != null) 'name_ru_snapshot': nameRuSnapshot,
      if (portionTkSnapshot != null) 'portion_tk_snapshot': portionTkSnapshot,
      if (portionRuSnapshot != null) 'portion_ru_snapshot': portionRuSnapshot,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FoodDiaryEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? refType,
    Value<String>? refId,
    Value<DateTime>? consumedAt,
    Value<String>? localDate,
    Value<String>? mealType,
    Value<double>? quantity,
    Value<double>? grams,
    Value<double>? kcal,
    Value<double>? carbG,
    Value<double>? proteinG,
    Value<double>? fatG,
    Value<String>? nameTkSnapshot,
    Value<String>? nameRuSnapshot,
    Value<String>? portionTkSnapshot,
    Value<String>? portionRuSnapshot,
    Value<int>? rowid,
  }) {
    return FoodDiaryEntriesCompanion(
      id: id ?? this.id,
      refType: refType ?? this.refType,
      refId: refId ?? this.refId,
      consumedAt: consumedAt ?? this.consumedAt,
      localDate: localDate ?? this.localDate,
      mealType: mealType ?? this.mealType,
      quantity: quantity ?? this.quantity,
      grams: grams ?? this.grams,
      kcal: kcal ?? this.kcal,
      carbG: carbG ?? this.carbG,
      proteinG: proteinG ?? this.proteinG,
      fatG: fatG ?? this.fatG,
      nameTkSnapshot: nameTkSnapshot ?? this.nameTkSnapshot,
      nameRuSnapshot: nameRuSnapshot ?? this.nameRuSnapshot,
      portionTkSnapshot: portionTkSnapshot ?? this.portionTkSnapshot,
      portionRuSnapshot: portionRuSnapshot ?? this.portionRuSnapshot,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (refType.present) {
      map['ref_type'] = Variable<String>(refType.value);
    }
    if (refId.present) {
      map['ref_id'] = Variable<String>(refId.value);
    }
    if (consumedAt.present) {
      map['consumed_at'] = Variable<DateTime>(consumedAt.value);
    }
    if (localDate.present) {
      map['local_date'] = Variable<String>(localDate.value);
    }
    if (mealType.present) {
      map['meal_type'] = Variable<String>(mealType.value);
    }
    if (quantity.present) {
      map['quantity'] = Variable<double>(quantity.value);
    }
    if (grams.present) {
      map['grams'] = Variable<double>(grams.value);
    }
    if (kcal.present) {
      map['kcal'] = Variable<double>(kcal.value);
    }
    if (carbG.present) {
      map['carb_g'] = Variable<double>(carbG.value);
    }
    if (proteinG.present) {
      map['protein_g'] = Variable<double>(proteinG.value);
    }
    if (fatG.present) {
      map['fat_g'] = Variable<double>(fatG.value);
    }
    if (nameTkSnapshot.present) {
      map['name_tk_snapshot'] = Variable<String>(nameTkSnapshot.value);
    }
    if (nameRuSnapshot.present) {
      map['name_ru_snapshot'] = Variable<String>(nameRuSnapshot.value);
    }
    if (portionTkSnapshot.present) {
      map['portion_tk_snapshot'] = Variable<String>(portionTkSnapshot.value);
    }
    if (portionRuSnapshot.present) {
      map['portion_ru_snapshot'] = Variable<String>(portionRuSnapshot.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodDiaryEntriesCompanion(')
          ..write('id: $id, ')
          ..write('refType: $refType, ')
          ..write('refId: $refId, ')
          ..write('consumedAt: $consumedAt, ')
          ..write('localDate: $localDate, ')
          ..write('mealType: $mealType, ')
          ..write('quantity: $quantity, ')
          ..write('grams: $grams, ')
          ..write('kcal: $kcal, ')
          ..write('carbG: $carbG, ')
          ..write('proteinG: $proteinG, ')
          ..write('fatG: $fatG, ')
          ..write('nameTkSnapshot: $nameTkSnapshot, ')
          ..write('nameRuSnapshot: $nameRuSnapshot, ')
          ..write('portionTkSnapshot: $portionTkSnapshot, ')
          ..write('portionRuSnapshot: $portionRuSnapshot, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FoodFavoritesTable extends FoodFavorites
    with TableInfo<$FoodFavoritesTable, FoodFavorite> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodFavoritesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _refTypeMeta = const VerificationMeta(
    'refType',
  );
  @override
  late final GeneratedColumn<String> refType = GeneratedColumn<String>(
    'ref_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _refIdMeta = const VerificationMeta('refId');
  @override
  late final GeneratedColumn<String> refId = GeneratedColumn<String>(
    'ref_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [id, refType, refId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'food_favorites';
  @override
  VerificationContext validateIntegrity(
    Insertable<FoodFavorite> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('ref_type')) {
      context.handle(
        _refTypeMeta,
        refType.isAcceptableOrUnknown(data['ref_type']!, _refTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_refTypeMeta);
    }
    if (data.containsKey('ref_id')) {
      context.handle(
        _refIdMeta,
        refId.isAcceptableOrUnknown(data['ref_id']!, _refIdMeta),
      );
    } else if (isInserting) {
      context.missing(_refIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FoodFavorite map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodFavorite(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      refType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ref_type'],
      )!,
      refId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ref_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $FoodFavoritesTable createAlias(String alias) {
    return $FoodFavoritesTable(attachedDatabase, alias);
  }
}

class FoodFavorite extends DataClass implements Insertable<FoodFavorite> {
  final String id;
  final String refType;
  final String refId;
  final DateTime createdAt;
  const FoodFavorite({
    required this.id,
    required this.refType,
    required this.refId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['ref_type'] = Variable<String>(refType);
    map['ref_id'] = Variable<String>(refId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  FoodFavoritesCompanion toCompanion(bool nullToAbsent) {
    return FoodFavoritesCompanion(
      id: Value(id),
      refType: Value(refType),
      refId: Value(refId),
      createdAt: Value(createdAt),
    );
  }

  factory FoodFavorite.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodFavorite(
      id: serializer.fromJson<String>(json['id']),
      refType: serializer.fromJson<String>(json['refType']),
      refId: serializer.fromJson<String>(json['refId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'refType': serializer.toJson<String>(refType),
      'refId': serializer.toJson<String>(refId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  FoodFavorite copyWith({
    String? id,
    String? refType,
    String? refId,
    DateTime? createdAt,
  }) => FoodFavorite(
    id: id ?? this.id,
    refType: refType ?? this.refType,
    refId: refId ?? this.refId,
    createdAt: createdAt ?? this.createdAt,
  );
  FoodFavorite copyWithCompanion(FoodFavoritesCompanion data) {
    return FoodFavorite(
      id: data.id.present ? data.id.value : this.id,
      refType: data.refType.present ? data.refType.value : this.refType,
      refId: data.refId.present ? data.refId.value : this.refId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodFavorite(')
          ..write('id: $id, ')
          ..write('refType: $refType, ')
          ..write('refId: $refId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, refType, refId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodFavorite &&
          other.id == this.id &&
          other.refType == this.refType &&
          other.refId == this.refId &&
          other.createdAt == this.createdAt);
}

class FoodFavoritesCompanion extends UpdateCompanion<FoodFavorite> {
  final Value<String> id;
  final Value<String> refType;
  final Value<String> refId;
  final Value<DateTime> createdAt;
  final Value<int> rowid;
  const FoodFavoritesCompanion({
    this.id = const Value.absent(),
    this.refType = const Value.absent(),
    this.refId = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FoodFavoritesCompanion.insert({
    required String id,
    required String refType,
    required String refId,
    this.createdAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       refType = Value(refType),
       refId = Value(refId);
  static Insertable<FoodFavorite> custom({
    Expression<String>? id,
    Expression<String>? refType,
    Expression<String>? refId,
    Expression<DateTime>? createdAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (refType != null) 'ref_type': refType,
      if (refId != null) 'ref_id': refId,
      if (createdAt != null) 'created_at': createdAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FoodFavoritesCompanion copyWith({
    Value<String>? id,
    Value<String>? refType,
    Value<String>? refId,
    Value<DateTime>? createdAt,
    Value<int>? rowid,
  }) {
    return FoodFavoritesCompanion(
      id: id ?? this.id,
      refType: refType ?? this.refType,
      refId: refId ?? this.refId,
      createdAt: createdAt ?? this.createdAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (refType.present) {
      map['ref_type'] = Variable<String>(refType.value);
    }
    if (refId.present) {
      map['ref_id'] = Variable<String>(refId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodFavoritesCompanion(')
          ..write('id: $id, ')
          ..write('refType: $refType, ')
          ..write('refId: $refId, ')
          ..write('createdAt: $createdAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FastingSessionsTable extends FastingSessions
    with TableInfo<$FastingSessionsTable, FastingSession> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FastingSessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _protocolMeta = const VerificationMeta(
    'protocol',
  );
  @override
  late final GeneratedColumn<String> protocol = GeneratedColumn<String>(
    'protocol',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetHoursMeta = const VerificationMeta(
    'targetHours',
  );
  @override
  late final GeneratedColumn<double> targetHours = GeneratedColumn<double>(
    'target_hours',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startAtMeta = const VerificationMeta(
    'startAt',
  );
  @override
  late final GeneratedColumn<DateTime> startAt = GeneratedColumn<DateTime>(
    'start_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endAtMeta = const VerificationMeta('endAt');
  @override
  late final GeneratedColumn<DateTime> endAt = GeneratedColumn<DateTime>(
    'end_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _reachedGoalMeta = const VerificationMeta(
    'reachedGoal',
  );
  @override
  late final GeneratedColumn<bool> reachedGoal = GeneratedColumn<bool>(
    'reached_goal',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("reached_goal" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    protocol,
    targetHours,
    startAt,
    endAt,
    reachedGoal,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'fasting_sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<FastingSession> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('protocol')) {
      context.handle(
        _protocolMeta,
        protocol.isAcceptableOrUnknown(data['protocol']!, _protocolMeta),
      );
    } else if (isInserting) {
      context.missing(_protocolMeta);
    }
    if (data.containsKey('target_hours')) {
      context.handle(
        _targetHoursMeta,
        targetHours.isAcceptableOrUnknown(
          data['target_hours']!,
          _targetHoursMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetHoursMeta);
    }
    if (data.containsKey('start_at')) {
      context.handle(
        _startAtMeta,
        startAt.isAcceptableOrUnknown(data['start_at']!, _startAtMeta),
      );
    } else if (isInserting) {
      context.missing(_startAtMeta);
    }
    if (data.containsKey('end_at')) {
      context.handle(
        _endAtMeta,
        endAt.isAcceptableOrUnknown(data['end_at']!, _endAtMeta),
      );
    }
    if (data.containsKey('reached_goal')) {
      context.handle(
        _reachedGoalMeta,
        reachedGoal.isAcceptableOrUnknown(
          data['reached_goal']!,
          _reachedGoalMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  FastingSession map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FastingSession(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      protocol: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}protocol'],
      )!,
      targetHours: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}target_hours'],
      )!,
      startAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_at'],
      )!,
      endAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_at'],
      ),
      reachedGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}reached_goal'],
      )!,
    );
  }

  @override
  $FastingSessionsTable createAlias(String alias) {
    return $FastingSessionsTable(attachedDatabase, alias);
  }
}

class FastingSession extends DataClass implements Insertable<FastingSession> {
  final String id;
  final String protocol;
  final double targetHours;
  final DateTime startAt;
  final DateTime? endAt;
  final bool reachedGoal;
  const FastingSession({
    required this.id,
    required this.protocol,
    required this.targetHours,
    required this.startAt,
    this.endAt,
    required this.reachedGoal,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['protocol'] = Variable<String>(protocol);
    map['target_hours'] = Variable<double>(targetHours);
    map['start_at'] = Variable<DateTime>(startAt);
    if (!nullToAbsent || endAt != null) {
      map['end_at'] = Variable<DateTime>(endAt);
    }
    map['reached_goal'] = Variable<bool>(reachedGoal);
    return map;
  }

  FastingSessionsCompanion toCompanion(bool nullToAbsent) {
    return FastingSessionsCompanion(
      id: Value(id),
      protocol: Value(protocol),
      targetHours: Value(targetHours),
      startAt: Value(startAt),
      endAt: endAt == null && nullToAbsent
          ? const Value.absent()
          : Value(endAt),
      reachedGoal: Value(reachedGoal),
    );
  }

  factory FastingSession.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FastingSession(
      id: serializer.fromJson<String>(json['id']),
      protocol: serializer.fromJson<String>(json['protocol']),
      targetHours: serializer.fromJson<double>(json['targetHours']),
      startAt: serializer.fromJson<DateTime>(json['startAt']),
      endAt: serializer.fromJson<DateTime?>(json['endAt']),
      reachedGoal: serializer.fromJson<bool>(json['reachedGoal']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'protocol': serializer.toJson<String>(protocol),
      'targetHours': serializer.toJson<double>(targetHours),
      'startAt': serializer.toJson<DateTime>(startAt),
      'endAt': serializer.toJson<DateTime?>(endAt),
      'reachedGoal': serializer.toJson<bool>(reachedGoal),
    };
  }

  FastingSession copyWith({
    String? id,
    String? protocol,
    double? targetHours,
    DateTime? startAt,
    Value<DateTime?> endAt = const Value.absent(),
    bool? reachedGoal,
  }) => FastingSession(
    id: id ?? this.id,
    protocol: protocol ?? this.protocol,
    targetHours: targetHours ?? this.targetHours,
    startAt: startAt ?? this.startAt,
    endAt: endAt.present ? endAt.value : this.endAt,
    reachedGoal: reachedGoal ?? this.reachedGoal,
  );
  FastingSession copyWithCompanion(FastingSessionsCompanion data) {
    return FastingSession(
      id: data.id.present ? data.id.value : this.id,
      protocol: data.protocol.present ? data.protocol.value : this.protocol,
      targetHours: data.targetHours.present
          ? data.targetHours.value
          : this.targetHours,
      startAt: data.startAt.present ? data.startAt.value : this.startAt,
      endAt: data.endAt.present ? data.endAt.value : this.endAt,
      reachedGoal: data.reachedGoal.present
          ? data.reachedGoal.value
          : this.reachedGoal,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FastingSession(')
          ..write('id: $id, ')
          ..write('protocol: $protocol, ')
          ..write('targetHours: $targetHours, ')
          ..write('startAt: $startAt, ')
          ..write('endAt: $endAt, ')
          ..write('reachedGoal: $reachedGoal')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, protocol, targetHours, startAt, endAt, reachedGoal);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FastingSession &&
          other.id == this.id &&
          other.protocol == this.protocol &&
          other.targetHours == this.targetHours &&
          other.startAt == this.startAt &&
          other.endAt == this.endAt &&
          other.reachedGoal == this.reachedGoal);
}

class FastingSessionsCompanion extends UpdateCompanion<FastingSession> {
  final Value<String> id;
  final Value<String> protocol;
  final Value<double> targetHours;
  final Value<DateTime> startAt;
  final Value<DateTime?> endAt;
  final Value<bool> reachedGoal;
  final Value<int> rowid;
  const FastingSessionsCompanion({
    this.id = const Value.absent(),
    this.protocol = const Value.absent(),
    this.targetHours = const Value.absent(),
    this.startAt = const Value.absent(),
    this.endAt = const Value.absent(),
    this.reachedGoal = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  FastingSessionsCompanion.insert({
    required String id,
    required String protocol,
    required double targetHours,
    required DateTime startAt,
    this.endAt = const Value.absent(),
    this.reachedGoal = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       protocol = Value(protocol),
       targetHours = Value(targetHours),
       startAt = Value(startAt);
  static Insertable<FastingSession> custom({
    Expression<String>? id,
    Expression<String>? protocol,
    Expression<double>? targetHours,
    Expression<DateTime>? startAt,
    Expression<DateTime>? endAt,
    Expression<bool>? reachedGoal,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (protocol != null) 'protocol': protocol,
      if (targetHours != null) 'target_hours': targetHours,
      if (startAt != null) 'start_at': startAt,
      if (endAt != null) 'end_at': endAt,
      if (reachedGoal != null) 'reached_goal': reachedGoal,
      if (rowid != null) 'rowid': rowid,
    });
  }

  FastingSessionsCompanion copyWith({
    Value<String>? id,
    Value<String>? protocol,
    Value<double>? targetHours,
    Value<DateTime>? startAt,
    Value<DateTime?>? endAt,
    Value<bool>? reachedGoal,
    Value<int>? rowid,
  }) {
    return FastingSessionsCompanion(
      id: id ?? this.id,
      protocol: protocol ?? this.protocol,
      targetHours: targetHours ?? this.targetHours,
      startAt: startAt ?? this.startAt,
      endAt: endAt ?? this.endAt,
      reachedGoal: reachedGoal ?? this.reachedGoal,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (protocol.present) {
      map['protocol'] = Variable<String>(protocol.value);
    }
    if (targetHours.present) {
      map['target_hours'] = Variable<double>(targetHours.value);
    }
    if (startAt.present) {
      map['start_at'] = Variable<DateTime>(startAt.value);
    }
    if (endAt.present) {
      map['end_at'] = Variable<DateTime>(endAt.value);
    }
    if (reachedGoal.present) {
      map['reached_goal'] = Variable<bool>(reachedGoal.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FastingSessionsCompanion(')
          ..write('id: $id, ')
          ..write('protocol: $protocol, ')
          ..write('targetHours: $targetHours, ')
          ..write('startAt: $startAt, ')
          ..write('endAt: $endAt, ')
          ..write('reachedGoal: $reachedGoal, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WeightEntriesTable extends WeightEntries
    with TableInfo<$WeightEntriesTable, WeightEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeightEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _localDateMeta = const VerificationMeta(
    'localDate',
  );
  @override
  late final GeneratedColumn<String> localDate = GeneratedColumn<String>(
    'local_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _kgMeta = const VerificationMeta('kg');
  @override
  late final GeneratedColumn<double> kg = GeneratedColumn<double>(
    'kg',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _recordedAtMeta = const VerificationMeta(
    'recordedAt',
  );
  @override
  late final GeneratedColumn<DateTime> recordedAt = GeneratedColumn<DateTime>(
    'recorded_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, localDate, kg, recordedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'weight_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<WeightEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('local_date')) {
      context.handle(
        _localDateMeta,
        localDate.isAcceptableOrUnknown(data['local_date']!, _localDateMeta),
      );
    } else if (isInserting) {
      context.missing(_localDateMeta);
    }
    if (data.containsKey('kg')) {
      context.handle(_kgMeta, kg.isAcceptableOrUnknown(data['kg']!, _kgMeta));
    } else if (isInserting) {
      context.missing(_kgMeta);
    }
    if (data.containsKey('recorded_at')) {
      context.handle(
        _recordedAtMeta,
        recordedAt.isAcceptableOrUnknown(data['recorded_at']!, _recordedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_recordedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WeightEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WeightEntry(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      localDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date'],
      )!,
      kg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}kg'],
      )!,
      recordedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}recorded_at'],
      )!,
    );
  }

  @override
  $WeightEntriesTable createAlias(String alias) {
    return $WeightEntriesTable(attachedDatabase, alias);
  }
}

class WeightEntry extends DataClass implements Insertable<WeightEntry> {
  final String id;
  final String localDate;
  final double kg;
  final DateTime recordedAt;
  const WeightEntry({
    required this.id,
    required this.localDate,
    required this.kg,
    required this.recordedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['local_date'] = Variable<String>(localDate);
    map['kg'] = Variable<double>(kg);
    map['recorded_at'] = Variable<DateTime>(recordedAt);
    return map;
  }

  WeightEntriesCompanion toCompanion(bool nullToAbsent) {
    return WeightEntriesCompanion(
      id: Value(id),
      localDate: Value(localDate),
      kg: Value(kg),
      recordedAt: Value(recordedAt),
    );
  }

  factory WeightEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WeightEntry(
      id: serializer.fromJson<String>(json['id']),
      localDate: serializer.fromJson<String>(json['localDate']),
      kg: serializer.fromJson<double>(json['kg']),
      recordedAt: serializer.fromJson<DateTime>(json['recordedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'localDate': serializer.toJson<String>(localDate),
      'kg': serializer.toJson<double>(kg),
      'recordedAt': serializer.toJson<DateTime>(recordedAt),
    };
  }

  WeightEntry copyWith({
    String? id,
    String? localDate,
    double? kg,
    DateTime? recordedAt,
  }) => WeightEntry(
    id: id ?? this.id,
    localDate: localDate ?? this.localDate,
    kg: kg ?? this.kg,
    recordedAt: recordedAt ?? this.recordedAt,
  );
  WeightEntry copyWithCompanion(WeightEntriesCompanion data) {
    return WeightEntry(
      id: data.id.present ? data.id.value : this.id,
      localDate: data.localDate.present ? data.localDate.value : this.localDate,
      kg: data.kg.present ? data.kg.value : this.kg,
      recordedAt: data.recordedAt.present
          ? data.recordedAt.value
          : this.recordedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WeightEntry(')
          ..write('id: $id, ')
          ..write('localDate: $localDate, ')
          ..write('kg: $kg, ')
          ..write('recordedAt: $recordedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, localDate, kg, recordedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WeightEntry &&
          other.id == this.id &&
          other.localDate == this.localDate &&
          other.kg == this.kg &&
          other.recordedAt == this.recordedAt);
}

class WeightEntriesCompanion extends UpdateCompanion<WeightEntry> {
  final Value<String> id;
  final Value<String> localDate;
  final Value<double> kg;
  final Value<DateTime> recordedAt;
  final Value<int> rowid;
  const WeightEntriesCompanion({
    this.id = const Value.absent(),
    this.localDate = const Value.absent(),
    this.kg = const Value.absent(),
    this.recordedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WeightEntriesCompanion.insert({
    required String id,
    required String localDate,
    required double kg,
    required DateTime recordedAt,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       localDate = Value(localDate),
       kg = Value(kg),
       recordedAt = Value(recordedAt);
  static Insertable<WeightEntry> custom({
    Expression<String>? id,
    Expression<String>? localDate,
    Expression<double>? kg,
    Expression<DateTime>? recordedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (localDate != null) 'local_date': localDate,
      if (kg != null) 'kg': kg,
      if (recordedAt != null) 'recorded_at': recordedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WeightEntriesCompanion copyWith({
    Value<String>? id,
    Value<String>? localDate,
    Value<double>? kg,
    Value<DateTime>? recordedAt,
    Value<int>? rowid,
  }) {
    return WeightEntriesCompanion(
      id: id ?? this.id,
      localDate: localDate ?? this.localDate,
      kg: kg ?? this.kg,
      recordedAt: recordedAt ?? this.recordedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (localDate.present) {
      map['local_date'] = Variable<String>(localDate.value);
    }
    if (kg.present) {
      map['kg'] = Variable<double>(kg.value);
    }
    if (recordedAt.present) {
      map['recorded_at'] = Variable<DateTime>(recordedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WeightEntriesCompanion(')
          ..write('id: $id, ')
          ..write('localDate: $localDate, ')
          ..write('kg: $kg, ')
          ..write('recordedAt: $recordedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WaterLogTable extends WaterLog
    with TableInfo<$WaterLogTable, WaterLogData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WaterLogTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _localDateMeta = const VerificationMeta(
    'localDate',
  );
  @override
  late final GeneratedColumn<String> localDate = GeneratedColumn<String>(
    'local_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cupsMeta = const VerificationMeta('cups');
  @override
  late final GeneratedColumn<int> cups = GeneratedColumn<int>(
    'cups',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  List<GeneratedColumn> get $columns => [localDate, cups];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'water_log';
  @override
  VerificationContext validateIntegrity(
    Insertable<WaterLogData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('local_date')) {
      context.handle(
        _localDateMeta,
        localDate.isAcceptableOrUnknown(data['local_date']!, _localDateMeta),
      );
    } else if (isInserting) {
      context.missing(_localDateMeta);
    }
    if (data.containsKey('cups')) {
      context.handle(
        _cupsMeta,
        cups.isAcceptableOrUnknown(data['cups']!, _cupsMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {localDate};
  @override
  WaterLogData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WaterLogData(
      localDate: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}local_date'],
      )!,
      cups: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cups'],
      )!,
    );
  }

  @override
  $WaterLogTable createAlias(String alias) {
    return $WaterLogTable(attachedDatabase, alias);
  }
}

class WaterLogData extends DataClass implements Insertable<WaterLogData> {
  final String localDate;
  final int cups;
  const WaterLogData({required this.localDate, required this.cups});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['local_date'] = Variable<String>(localDate);
    map['cups'] = Variable<int>(cups);
    return map;
  }

  WaterLogCompanion toCompanion(bool nullToAbsent) {
    return WaterLogCompanion(localDate: Value(localDate), cups: Value(cups));
  }

  factory WaterLogData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WaterLogData(
      localDate: serializer.fromJson<String>(json['localDate']),
      cups: serializer.fromJson<int>(json['cups']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'localDate': serializer.toJson<String>(localDate),
      'cups': serializer.toJson<int>(cups),
    };
  }

  WaterLogData copyWith({String? localDate, int? cups}) => WaterLogData(
    localDate: localDate ?? this.localDate,
    cups: cups ?? this.cups,
  );
  WaterLogData copyWithCompanion(WaterLogCompanion data) {
    return WaterLogData(
      localDate: data.localDate.present ? data.localDate.value : this.localDate,
      cups: data.cups.present ? data.cups.value : this.cups,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WaterLogData(')
          ..write('localDate: $localDate, ')
          ..write('cups: $cups')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(localDate, cups);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WaterLogData &&
          other.localDate == this.localDate &&
          other.cups == this.cups);
}

class WaterLogCompanion extends UpdateCompanion<WaterLogData> {
  final Value<String> localDate;
  final Value<int> cups;
  final Value<int> rowid;
  const WaterLogCompanion({
    this.localDate = const Value.absent(),
    this.cups = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WaterLogCompanion.insert({
    required String localDate,
    this.cups = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : localDate = Value(localDate);
  static Insertable<WaterLogData> custom({
    Expression<String>? localDate,
    Expression<int>? cups,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (localDate != null) 'local_date': localDate,
      if (cups != null) 'cups': cups,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WaterLogCompanion copyWith({
    Value<String>? localDate,
    Value<int>? cups,
    Value<int>? rowid,
  }) {
    return WaterLogCompanion(
      localDate: localDate ?? this.localDate,
      cups: cups ?? this.cups,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (localDate.present) {
      map['local_date'] = Variable<String>(localDate.value);
    }
    if (cups.present) {
      map['cups'] = Variable<int>(cups.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WaterLogCompanion(')
          ..write('localDate: $localDate, ')
          ..write('cups: $cups, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MetricGoalsTable extends MetricGoals
    with TableInfo<$MetricGoalsTable, MetricGoal> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MetricGoalsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(_metricGoalsRowId),
  );
  static const VerificationMeta _calorieGoalMeta = const VerificationMeta(
    'calorieGoal',
  );
  @override
  late final GeneratedColumn<double> calorieGoal = GeneratedColumn<double>(
    'calorie_goal',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    defaultValue: const Constant(defaultMetricCalorieGoal),
  );
  static const VerificationMeta _stepsGoalMeta = const VerificationMeta(
    'stepsGoal',
  );
  @override
  late final GeneratedColumn<int> stepsGoal = GeneratedColumn<int>(
    'steps_goal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(defaultMetricStepsGoal),
  );
  static const VerificationMeta _waterGoalMeta = const VerificationMeta(
    'waterGoal',
  );
  @override
  late final GeneratedColumn<int> waterGoal = GeneratedColumn<int>(
    'water_goal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(defaultMetricWaterGoal),
  );
  @override
  List<GeneratedColumn> get $columns => [id, calorieGoal, stepsGoal, waterGoal];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'metric_goals';
  @override
  VerificationContext validateIntegrity(
    Insertable<MetricGoal> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('calorie_goal')) {
      context.handle(
        _calorieGoalMeta,
        calorieGoal.isAcceptableOrUnknown(
          data['calorie_goal']!,
          _calorieGoalMeta,
        ),
      );
    }
    if (data.containsKey('steps_goal')) {
      context.handle(
        _stepsGoalMeta,
        stepsGoal.isAcceptableOrUnknown(data['steps_goal']!, _stepsGoalMeta),
      );
    }
    if (data.containsKey('water_goal')) {
      context.handle(
        _waterGoalMeta,
        waterGoal.isAcceptableOrUnknown(data['water_goal']!, _waterGoalMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MetricGoal map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MetricGoal(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      calorieGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}calorie_goal'],
      )!,
      stepsGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}steps_goal'],
      )!,
      waterGoal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}water_goal'],
      )!,
    );
  }

  @override
  $MetricGoalsTable createAlias(String alias) {
    return $MetricGoalsTable(attachedDatabase, alias);
  }
}

class MetricGoal extends DataClass implements Insertable<MetricGoal> {
  final int id;
  final double calorieGoal;
  final int stepsGoal;
  final int waterGoal;
  const MetricGoal({
    required this.id,
    required this.calorieGoal,
    required this.stepsGoal,
    required this.waterGoal,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['calorie_goal'] = Variable<double>(calorieGoal);
    map['steps_goal'] = Variable<int>(stepsGoal);
    map['water_goal'] = Variable<int>(waterGoal);
    return map;
  }

  MetricGoalsCompanion toCompanion(bool nullToAbsent) {
    return MetricGoalsCompanion(
      id: Value(id),
      calorieGoal: Value(calorieGoal),
      stepsGoal: Value(stepsGoal),
      waterGoal: Value(waterGoal),
    );
  }

  factory MetricGoal.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MetricGoal(
      id: serializer.fromJson<int>(json['id']),
      calorieGoal: serializer.fromJson<double>(json['calorieGoal']),
      stepsGoal: serializer.fromJson<int>(json['stepsGoal']),
      waterGoal: serializer.fromJson<int>(json['waterGoal']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'calorieGoal': serializer.toJson<double>(calorieGoal),
      'stepsGoal': serializer.toJson<int>(stepsGoal),
      'waterGoal': serializer.toJson<int>(waterGoal),
    };
  }

  MetricGoal copyWith({
    int? id,
    double? calorieGoal,
    int? stepsGoal,
    int? waterGoal,
  }) => MetricGoal(
    id: id ?? this.id,
    calorieGoal: calorieGoal ?? this.calorieGoal,
    stepsGoal: stepsGoal ?? this.stepsGoal,
    waterGoal: waterGoal ?? this.waterGoal,
  );
  MetricGoal copyWithCompanion(MetricGoalsCompanion data) {
    return MetricGoal(
      id: data.id.present ? data.id.value : this.id,
      calorieGoal: data.calorieGoal.present
          ? data.calorieGoal.value
          : this.calorieGoal,
      stepsGoal: data.stepsGoal.present ? data.stepsGoal.value : this.stepsGoal,
      waterGoal: data.waterGoal.present ? data.waterGoal.value : this.waterGoal,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MetricGoal(')
          ..write('id: $id, ')
          ..write('calorieGoal: $calorieGoal, ')
          ..write('stepsGoal: $stepsGoal, ')
          ..write('waterGoal: $waterGoal')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, calorieGoal, stepsGoal, waterGoal);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MetricGoal &&
          other.id == this.id &&
          other.calorieGoal == this.calorieGoal &&
          other.stepsGoal == this.stepsGoal &&
          other.waterGoal == this.waterGoal);
}

class MetricGoalsCompanion extends UpdateCompanion<MetricGoal> {
  final Value<int> id;
  final Value<double> calorieGoal;
  final Value<int> stepsGoal;
  final Value<int> waterGoal;
  const MetricGoalsCompanion({
    this.id = const Value.absent(),
    this.calorieGoal = const Value.absent(),
    this.stepsGoal = const Value.absent(),
    this.waterGoal = const Value.absent(),
  });
  MetricGoalsCompanion.insert({
    this.id = const Value.absent(),
    this.calorieGoal = const Value.absent(),
    this.stepsGoal = const Value.absent(),
    this.waterGoal = const Value.absent(),
  });
  static Insertable<MetricGoal> custom({
    Expression<int>? id,
    Expression<double>? calorieGoal,
    Expression<int>? stepsGoal,
    Expression<int>? waterGoal,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (calorieGoal != null) 'calorie_goal': calorieGoal,
      if (stepsGoal != null) 'steps_goal': stepsGoal,
      if (waterGoal != null) 'water_goal': waterGoal,
    });
  }

  MetricGoalsCompanion copyWith({
    Value<int>? id,
    Value<double>? calorieGoal,
    Value<int>? stepsGoal,
    Value<int>? waterGoal,
  }) {
    return MetricGoalsCompanion(
      id: id ?? this.id,
      calorieGoal: calorieGoal ?? this.calorieGoal,
      stepsGoal: stepsGoal ?? this.stepsGoal,
      waterGoal: waterGoal ?? this.waterGoal,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (calorieGoal.present) {
      map['calorie_goal'] = Variable<double>(calorieGoal.value);
    }
    if (stepsGoal.present) {
      map['steps_goal'] = Variable<int>(stepsGoal.value);
    }
    if (waterGoal.present) {
      map['water_goal'] = Variable<int>(waterGoal.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MetricGoalsCompanion(')
          ..write('id: $id, ')
          ..write('calorieGoal: $calorieGoal, ')
          ..write('stepsGoal: $stepsGoal, ')
          ..write('waterGoal: $waterGoal')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $FoodCategoriesTable foodCategories = $FoodCategoriesTable(this);
  late final $FoodItemsTable foodItems = $FoodItemsTable(this);
  late final $CustomFoodsTable customFoods = $CustomFoodsTable(this);
  late final $FoodDiaryEntriesTable foodDiaryEntries = $FoodDiaryEntriesTable(
    this,
  );
  late final $FoodFavoritesTable foodFavorites = $FoodFavoritesTable(this);
  late final $FastingSessionsTable fastingSessions = $FastingSessionsTable(
    this,
  );
  late final $WeightEntriesTable weightEntries = $WeightEntriesTable(this);
  late final $WaterLogTable waterLog = $WaterLogTable(this);
  late final $MetricGoalsTable metricGoals = $MetricGoalsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    foodCategories,
    foodItems,
    customFoods,
    foodDiaryEntries,
    foodFavorites,
    fastingSessions,
    weightEntries,
    waterLog,
    metricGoals,
  ];
}

typedef $$FoodCategoriesTableCreateCompanionBuilder =
    FoodCategoriesCompanion Function({
      Value<int> id,
      required String nameTk,
      required String nameRu,
      Value<int> sortOrder,
    });
typedef $$FoodCategoriesTableUpdateCompanionBuilder =
    FoodCategoriesCompanion Function({
      Value<int> id,
      Value<String> nameTk,
      Value<String> nameRu,
      Value<int> sortOrder,
    });

final class $$FoodCategoriesTableReferences
    extends BaseReferences<_$AppDatabase, $FoodCategoriesTable, FoodCategory> {
  $$FoodCategoriesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$FoodItemsTable, List<FoodItem>>
  _foodItemsRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.foodItems,
    aliasName: 'food_categories__id__food_items__category_id',
  );

  $$FoodItemsTableProcessedTableManager get foodItemsRefs {
    final manager = $$FoodItemsTableTableManager(
      $_db,
      $_db.foodItems,
    ).filter((f) => f.categoryId.id.sqlEquals($_itemColumn<int>('id')!));

    final cache = $_typedResult.readTableOrNull(_foodItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$FoodCategoriesTableFilterComposer
    extends Composer<_$AppDatabase, $FoodCategoriesTable> {
  $$FoodCategoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameTk => $composableBuilder(
    column: $table.nameTk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameRu => $composableBuilder(
    column: $table.nameRu,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> foodItemsRefs(
    Expression<bool> Function($$FoodItemsTableFilterComposer f) f,
  ) {
    final $$FoodItemsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.foodItems,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodItemsTableFilterComposer(
            $db: $db,
            $table: $db.foodItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FoodCategoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodCategoriesTable> {
  $$FoodCategoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameTk => $composableBuilder(
    column: $table.nameTk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameRu => $composableBuilder(
    column: $table.nameRu,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sortOrder => $composableBuilder(
    column: $table.sortOrder,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FoodCategoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodCategoriesTable> {
  $$FoodCategoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nameTk =>
      $composableBuilder(column: $table.nameTk, builder: (column) => column);

  GeneratedColumn<String> get nameRu =>
      $composableBuilder(column: $table.nameRu, builder: (column) => column);

  GeneratedColumn<int> get sortOrder =>
      $composableBuilder(column: $table.sortOrder, builder: (column) => column);

  Expression<T> foodItemsRefs<T extends Object>(
    Expression<T> Function($$FoodItemsTableAnnotationComposer a) f,
  ) {
    final $$FoodItemsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.foodItems,
      getReferencedColumn: (t) => t.categoryId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodItemsTableAnnotationComposer(
            $db: $db,
            $table: $db.foodItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$FoodCategoriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FoodCategoriesTable,
          FoodCategory,
          $$FoodCategoriesTableFilterComposer,
          $$FoodCategoriesTableOrderingComposer,
          $$FoodCategoriesTableAnnotationComposer,
          $$FoodCategoriesTableCreateCompanionBuilder,
          $$FoodCategoriesTableUpdateCompanionBuilder,
          (FoodCategory, $$FoodCategoriesTableReferences),
          FoodCategory,
          PrefetchHooks Function({bool foodItemsRefs})
        > {
  $$FoodCategoriesTableTableManager(
    _$AppDatabase db,
    $FoodCategoriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodCategoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodCategoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodCategoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nameTk = const Value.absent(),
                Value<String> nameRu = const Value.absent(),
                Value<int> sortOrder = const Value.absent(),
              }) => FoodCategoriesCompanion(
                id: id,
                nameTk: nameTk,
                nameRu: nameRu,
                sortOrder: sortOrder,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nameTk,
                required String nameRu,
                Value<int> sortOrder = const Value.absent(),
              }) => FoodCategoriesCompanion.insert(
                id: id,
                nameTk: nameTk,
                nameRu: nameRu,
                sortOrder: sortOrder,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$FoodCategoriesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({foodItemsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (foodItemsRefs) db.foodItems],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (foodItemsRefs)
                    await $_getPrefetchedData<
                      FoodCategory,
                      $FoodCategoriesTable,
                      FoodItem
                    >(
                      currentTable: table,
                      referencedTable: $$FoodCategoriesTableReferences
                          ._foodItemsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$FoodCategoriesTableReferences(
                            db,
                            table,
                            p0,
                          ).foodItemsRefs,
                      referencedItemsForCurrentItem: (item, referencedItems) =>
                          referencedItems.where((e) => e.categoryId == item.id),
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$FoodCategoriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FoodCategoriesTable,
      FoodCategory,
      $$FoodCategoriesTableFilterComposer,
      $$FoodCategoriesTableOrderingComposer,
      $$FoodCategoriesTableAnnotationComposer,
      $$FoodCategoriesTableCreateCompanionBuilder,
      $$FoodCategoriesTableUpdateCompanionBuilder,
      (FoodCategory, $$FoodCategoriesTableReferences),
      FoodCategory,
      PrefetchHooks Function({bool foodItemsRefs})
    >;
typedef $$FoodItemsTableCreateCompanionBuilder =
    FoodItemsCompanion Function({
      Value<int> id,
      required String nameTk,
      required String nameRu,
      required int categoryId,
      required String portionTk,
      required String portionRu,
      required double grams,
      required double kcal,
      required double carbG,
      required double proteinG,
      required double fatG,
      Value<String> servingMeasure,
      Value<String?> sourceType,
      Value<String?> confidence,
      Value<bool> needsLocalVerification,
      Value<int> datasetVersion,
      Value<bool> active,
    });
typedef $$FoodItemsTableUpdateCompanionBuilder =
    FoodItemsCompanion Function({
      Value<int> id,
      Value<String> nameTk,
      Value<String> nameRu,
      Value<int> categoryId,
      Value<String> portionTk,
      Value<String> portionRu,
      Value<double> grams,
      Value<double> kcal,
      Value<double> carbG,
      Value<double> proteinG,
      Value<double> fatG,
      Value<String> servingMeasure,
      Value<String?> sourceType,
      Value<String?> confidence,
      Value<bool> needsLocalVerification,
      Value<int> datasetVersion,
      Value<bool> active,
    });

final class $$FoodItemsTableReferences
    extends BaseReferences<_$AppDatabase, $FoodItemsTable, FoodItem> {
  $$FoodItemsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $FoodCategoriesTable _categoryIdTable(_$AppDatabase db) => db
      .foodCategories
      .createAlias('food_items__category_id__food_categories__id');

  $$FoodCategoriesTableProcessedTableManager get categoryId {
    final $_column = $_itemColumn<int>('category_id')!;

    final manager = $$FoodCategoriesTableTableManager(
      $_db,
      $_db.foodCategories,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_categoryIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$FoodItemsTableFilterComposer
    extends Composer<_$AppDatabase, $FoodItemsTable> {
  $$FoodItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameTk => $composableBuilder(
    column: $table.nameTk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameRu => $composableBuilder(
    column: $table.nameRu,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get portionTk => $composableBuilder(
    column: $table.portionTk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get portionRu => $composableBuilder(
    column: $table.portionRu,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get grams => $composableBuilder(
    column: $table.grams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbG => $composableBuilder(
    column: $table.carbG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get proteinG => $composableBuilder(
    column: $table.proteinG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fatG => $composableBuilder(
    column: $table.fatG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get servingMeasure => $composableBuilder(
    column: $table.servingMeasure,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get needsLocalVerification => $composableBuilder(
    column: $table.needsLocalVerification,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get datasetVersion => $composableBuilder(
    column: $table.datasetVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnFilters(column),
  );

  $$FoodCategoriesTableFilterComposer get categoryId {
    final $$FoodCategoriesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.foodCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodCategoriesTableFilterComposer(
            $db: $db,
            $table: $db.foodCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FoodItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodItemsTable> {
  $$FoodItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameTk => $composableBuilder(
    column: $table.nameTk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameRu => $composableBuilder(
    column: $table.nameRu,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get portionTk => $composableBuilder(
    column: $table.portionTk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get portionRu => $composableBuilder(
    column: $table.portionRu,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get grams => $composableBuilder(
    column: $table.grams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbG => $composableBuilder(
    column: $table.carbG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get proteinG => $composableBuilder(
    column: $table.proteinG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fatG => $composableBuilder(
    column: $table.fatG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get servingMeasure => $composableBuilder(
    column: $table.servingMeasure,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get needsLocalVerification => $composableBuilder(
    column: $table.needsLocalVerification,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get datasetVersion => $composableBuilder(
    column: $table.datasetVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get active => $composableBuilder(
    column: $table.active,
    builder: (column) => ColumnOrderings(column),
  );

  $$FoodCategoriesTableOrderingComposer get categoryId {
    final $$FoodCategoriesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.foodCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodCategoriesTableOrderingComposer(
            $db: $db,
            $table: $db.foodCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FoodItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodItemsTable> {
  $$FoodItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nameTk =>
      $composableBuilder(column: $table.nameTk, builder: (column) => column);

  GeneratedColumn<String> get nameRu =>
      $composableBuilder(column: $table.nameRu, builder: (column) => column);

  GeneratedColumn<String> get portionTk =>
      $composableBuilder(column: $table.portionTk, builder: (column) => column);

  GeneratedColumn<String> get portionRu =>
      $composableBuilder(column: $table.portionRu, builder: (column) => column);

  GeneratedColumn<double> get grams =>
      $composableBuilder(column: $table.grams, builder: (column) => column);

  GeneratedColumn<double> get kcal =>
      $composableBuilder(column: $table.kcal, builder: (column) => column);

  GeneratedColumn<double> get carbG =>
      $composableBuilder(column: $table.carbG, builder: (column) => column);

  GeneratedColumn<double> get proteinG =>
      $composableBuilder(column: $table.proteinG, builder: (column) => column);

  GeneratedColumn<double> get fatG =>
      $composableBuilder(column: $table.fatG, builder: (column) => column);

  GeneratedColumn<String> get servingMeasure => $composableBuilder(
    column: $table.servingMeasure,
    builder: (column) => column,
  );

  GeneratedColumn<String> get sourceType => $composableBuilder(
    column: $table.sourceType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get confidence => $composableBuilder(
    column: $table.confidence,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get needsLocalVerification => $composableBuilder(
    column: $table.needsLocalVerification,
    builder: (column) => column,
  );

  GeneratedColumn<int> get datasetVersion => $composableBuilder(
    column: $table.datasetVersion,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get active =>
      $composableBuilder(column: $table.active, builder: (column) => column);

  $$FoodCategoriesTableAnnotationComposer get categoryId {
    final $$FoodCategoriesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.categoryId,
      referencedTable: $db.foodCategories,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$FoodCategoriesTableAnnotationComposer(
            $db: $db,
            $table: $db.foodCategories,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$FoodItemsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FoodItemsTable,
          FoodItem,
          $$FoodItemsTableFilterComposer,
          $$FoodItemsTableOrderingComposer,
          $$FoodItemsTableAnnotationComposer,
          $$FoodItemsTableCreateCompanionBuilder,
          $$FoodItemsTableUpdateCompanionBuilder,
          (FoodItem, $$FoodItemsTableReferences),
          FoodItem,
          PrefetchHooks Function({bool categoryId})
        > {
  $$FoodItemsTableTableManager(_$AppDatabase db, $FoodItemsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> nameTk = const Value.absent(),
                Value<String> nameRu = const Value.absent(),
                Value<int> categoryId = const Value.absent(),
                Value<String> portionTk = const Value.absent(),
                Value<String> portionRu = const Value.absent(),
                Value<double> grams = const Value.absent(),
                Value<double> kcal = const Value.absent(),
                Value<double> carbG = const Value.absent(),
                Value<double> proteinG = const Value.absent(),
                Value<double> fatG = const Value.absent(),
                Value<String> servingMeasure = const Value.absent(),
                Value<String?> sourceType = const Value.absent(),
                Value<String?> confidence = const Value.absent(),
                Value<bool> needsLocalVerification = const Value.absent(),
                Value<int> datasetVersion = const Value.absent(),
                Value<bool> active = const Value.absent(),
              }) => FoodItemsCompanion(
                id: id,
                nameTk: nameTk,
                nameRu: nameRu,
                categoryId: categoryId,
                portionTk: portionTk,
                portionRu: portionRu,
                grams: grams,
                kcal: kcal,
                carbG: carbG,
                proteinG: proteinG,
                fatG: fatG,
                servingMeasure: servingMeasure,
                sourceType: sourceType,
                confidence: confidence,
                needsLocalVerification: needsLocalVerification,
                datasetVersion: datasetVersion,
                active: active,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String nameTk,
                required String nameRu,
                required int categoryId,
                required String portionTk,
                required String portionRu,
                required double grams,
                required double kcal,
                required double carbG,
                required double proteinG,
                required double fatG,
                Value<String> servingMeasure = const Value.absent(),
                Value<String?> sourceType = const Value.absent(),
                Value<String?> confidence = const Value.absent(),
                Value<bool> needsLocalVerification = const Value.absent(),
                Value<int> datasetVersion = const Value.absent(),
                Value<bool> active = const Value.absent(),
              }) => FoodItemsCompanion.insert(
                id: id,
                nameTk: nameTk,
                nameRu: nameRu,
                categoryId: categoryId,
                portionTk: portionTk,
                portionRu: portionRu,
                grams: grams,
                kcal: kcal,
                carbG: carbG,
                proteinG: proteinG,
                fatG: fatG,
                servingMeasure: servingMeasure,
                sourceType: sourceType,
                confidence: confidence,
                needsLocalVerification: needsLocalVerification,
                datasetVersion: datasetVersion,
                active: active,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable(table),
                  $$FoodItemsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({categoryId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (categoryId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.categoryId,
                                referencedTable: $$FoodItemsTableReferences
                                    ._categoryIdTable(db),
                                referencedColumn: $$FoodItemsTableReferences
                                    ._categoryIdTable(db)
                                    .id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$FoodItemsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FoodItemsTable,
      FoodItem,
      $$FoodItemsTableFilterComposer,
      $$FoodItemsTableOrderingComposer,
      $$FoodItemsTableAnnotationComposer,
      $$FoodItemsTableCreateCompanionBuilder,
      $$FoodItemsTableUpdateCompanionBuilder,
      (FoodItem, $$FoodItemsTableReferences),
      FoodItem,
      PrefetchHooks Function({bool categoryId})
    >;
typedef $$CustomFoodsTableCreateCompanionBuilder =
    CustomFoodsCompanion Function({
      required String id,
      required String nameTk,
      required String nameRu,
      required String portionTk,
      required String portionRu,
      required double grams,
      required double kcal,
      required double carbG,
      required double proteinG,
      required double fatG,
      Value<DateTime> createdAt,
      Value<bool> archived,
      Value<int> rowid,
    });
typedef $$CustomFoodsTableUpdateCompanionBuilder =
    CustomFoodsCompanion Function({
      Value<String> id,
      Value<String> nameTk,
      Value<String> nameRu,
      Value<String> portionTk,
      Value<String> portionRu,
      Value<double> grams,
      Value<double> kcal,
      Value<double> carbG,
      Value<double> proteinG,
      Value<double> fatG,
      Value<DateTime> createdAt,
      Value<bool> archived,
      Value<int> rowid,
    });

class $$CustomFoodsTableFilterComposer
    extends Composer<_$AppDatabase, $CustomFoodsTable> {
  $$CustomFoodsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameTk => $composableBuilder(
    column: $table.nameTk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameRu => $composableBuilder(
    column: $table.nameRu,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get portionTk => $composableBuilder(
    column: $table.portionTk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get portionRu => $composableBuilder(
    column: $table.portionRu,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get grams => $composableBuilder(
    column: $table.grams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbG => $composableBuilder(
    column: $table.carbG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get proteinG => $composableBuilder(
    column: $table.proteinG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fatG => $composableBuilder(
    column: $table.fatG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CustomFoodsTableOrderingComposer
    extends Composer<_$AppDatabase, $CustomFoodsTable> {
  $$CustomFoodsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameTk => $composableBuilder(
    column: $table.nameTk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameRu => $composableBuilder(
    column: $table.nameRu,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get portionTk => $composableBuilder(
    column: $table.portionTk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get portionRu => $composableBuilder(
    column: $table.portionRu,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get grams => $composableBuilder(
    column: $table.grams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbG => $composableBuilder(
    column: $table.carbG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get proteinG => $composableBuilder(
    column: $table.proteinG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fatG => $composableBuilder(
    column: $table.fatG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get archived => $composableBuilder(
    column: $table.archived,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CustomFoodsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CustomFoodsTable> {
  $$CustomFoodsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get nameTk =>
      $composableBuilder(column: $table.nameTk, builder: (column) => column);

  GeneratedColumn<String> get nameRu =>
      $composableBuilder(column: $table.nameRu, builder: (column) => column);

  GeneratedColumn<String> get portionTk =>
      $composableBuilder(column: $table.portionTk, builder: (column) => column);

  GeneratedColumn<String> get portionRu =>
      $composableBuilder(column: $table.portionRu, builder: (column) => column);

  GeneratedColumn<double> get grams =>
      $composableBuilder(column: $table.grams, builder: (column) => column);

  GeneratedColumn<double> get kcal =>
      $composableBuilder(column: $table.kcal, builder: (column) => column);

  GeneratedColumn<double> get carbG =>
      $composableBuilder(column: $table.carbG, builder: (column) => column);

  GeneratedColumn<double> get proteinG =>
      $composableBuilder(column: $table.proteinG, builder: (column) => column);

  GeneratedColumn<double> get fatG =>
      $composableBuilder(column: $table.fatG, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<bool> get archived =>
      $composableBuilder(column: $table.archived, builder: (column) => column);
}

class $$CustomFoodsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CustomFoodsTable,
          CustomFood,
          $$CustomFoodsTableFilterComposer,
          $$CustomFoodsTableOrderingComposer,
          $$CustomFoodsTableAnnotationComposer,
          $$CustomFoodsTableCreateCompanionBuilder,
          $$CustomFoodsTableUpdateCompanionBuilder,
          (
            CustomFood,
            BaseReferences<_$AppDatabase, $CustomFoodsTable, CustomFood>,
          ),
          CustomFood,
          PrefetchHooks Function()
        > {
  $$CustomFoodsTableTableManager(_$AppDatabase db, $CustomFoodsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CustomFoodsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CustomFoodsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CustomFoodsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> nameTk = const Value.absent(),
                Value<String> nameRu = const Value.absent(),
                Value<String> portionTk = const Value.absent(),
                Value<String> portionRu = const Value.absent(),
                Value<double> grams = const Value.absent(),
                Value<double> kcal = const Value.absent(),
                Value<double> carbG = const Value.absent(),
                Value<double> proteinG = const Value.absent(),
                Value<double> fatG = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<bool> archived = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomFoodsCompanion(
                id: id,
                nameTk: nameTk,
                nameRu: nameRu,
                portionTk: portionTk,
                portionRu: portionRu,
                grams: grams,
                kcal: kcal,
                carbG: carbG,
                proteinG: proteinG,
                fatG: fatG,
                createdAt: createdAt,
                archived: archived,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String nameTk,
                required String nameRu,
                required String portionTk,
                required String portionRu,
                required double grams,
                required double kcal,
                required double carbG,
                required double proteinG,
                required double fatG,
                Value<DateTime> createdAt = const Value.absent(),
                Value<bool> archived = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CustomFoodsCompanion.insert(
                id: id,
                nameTk: nameTk,
                nameRu: nameRu,
                portionTk: portionTk,
                portionRu: portionRu,
                grams: grams,
                kcal: kcal,
                carbG: carbG,
                proteinG: proteinG,
                fatG: fatG,
                createdAt: createdAt,
                archived: archived,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CustomFoodsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CustomFoodsTable,
      CustomFood,
      $$CustomFoodsTableFilterComposer,
      $$CustomFoodsTableOrderingComposer,
      $$CustomFoodsTableAnnotationComposer,
      $$CustomFoodsTableCreateCompanionBuilder,
      $$CustomFoodsTableUpdateCompanionBuilder,
      (
        CustomFood,
        BaseReferences<_$AppDatabase, $CustomFoodsTable, CustomFood>,
      ),
      CustomFood,
      PrefetchHooks Function()
    >;
typedef $$FoodDiaryEntriesTableCreateCompanionBuilder =
    FoodDiaryEntriesCompanion Function({
      required String id,
      required String refType,
      required String refId,
      required DateTime consumedAt,
      required String localDate,
      required String mealType,
      required double quantity,
      required double grams,
      required double kcal,
      required double carbG,
      required double proteinG,
      required double fatG,
      required String nameTkSnapshot,
      required String nameRuSnapshot,
      required String portionTkSnapshot,
      required String portionRuSnapshot,
      Value<int> rowid,
    });
typedef $$FoodDiaryEntriesTableUpdateCompanionBuilder =
    FoodDiaryEntriesCompanion Function({
      Value<String> id,
      Value<String> refType,
      Value<String> refId,
      Value<DateTime> consumedAt,
      Value<String> localDate,
      Value<String> mealType,
      Value<double> quantity,
      Value<double> grams,
      Value<double> kcal,
      Value<double> carbG,
      Value<double> proteinG,
      Value<double> fatG,
      Value<String> nameTkSnapshot,
      Value<String> nameRuSnapshot,
      Value<String> portionTkSnapshot,
      Value<String> portionRuSnapshot,
      Value<int> rowid,
    });

class $$FoodDiaryEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $FoodDiaryEntriesTable> {
  $$FoodDiaryEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get refType => $composableBuilder(
    column: $table.refType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get consumedAt => $composableBuilder(
    column: $table.consumedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mealType => $composableBuilder(
    column: $table.mealType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get grams => $composableBuilder(
    column: $table.grams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get carbG => $composableBuilder(
    column: $table.carbG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get proteinG => $composableBuilder(
    column: $table.proteinG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get fatG => $composableBuilder(
    column: $table.fatG,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameTkSnapshot => $composableBuilder(
    column: $table.nameTkSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nameRuSnapshot => $composableBuilder(
    column: $table.nameRuSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get portionTkSnapshot => $composableBuilder(
    column: $table.portionTkSnapshot,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get portionRuSnapshot => $composableBuilder(
    column: $table.portionRuSnapshot,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FoodDiaryEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodDiaryEntriesTable> {
  $$FoodDiaryEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get refType => $composableBuilder(
    column: $table.refType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get consumedAt => $composableBuilder(
    column: $table.consumedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mealType => $composableBuilder(
    column: $table.mealType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get quantity => $composableBuilder(
    column: $table.quantity,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get grams => $composableBuilder(
    column: $table.grams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kcal => $composableBuilder(
    column: $table.kcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get carbG => $composableBuilder(
    column: $table.carbG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get proteinG => $composableBuilder(
    column: $table.proteinG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get fatG => $composableBuilder(
    column: $table.fatG,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameTkSnapshot => $composableBuilder(
    column: $table.nameTkSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameRuSnapshot => $composableBuilder(
    column: $table.nameRuSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get portionTkSnapshot => $composableBuilder(
    column: $table.portionTkSnapshot,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get portionRuSnapshot => $composableBuilder(
    column: $table.portionRuSnapshot,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FoodDiaryEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodDiaryEntriesTable> {
  $$FoodDiaryEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get refType =>
      $composableBuilder(column: $table.refType, builder: (column) => column);

  GeneratedColumn<String> get refId =>
      $composableBuilder(column: $table.refId, builder: (column) => column);

  GeneratedColumn<DateTime> get consumedAt => $composableBuilder(
    column: $table.consumedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get localDate =>
      $composableBuilder(column: $table.localDate, builder: (column) => column);

  GeneratedColumn<String> get mealType =>
      $composableBuilder(column: $table.mealType, builder: (column) => column);

  GeneratedColumn<double> get quantity =>
      $composableBuilder(column: $table.quantity, builder: (column) => column);

  GeneratedColumn<double> get grams =>
      $composableBuilder(column: $table.grams, builder: (column) => column);

  GeneratedColumn<double> get kcal =>
      $composableBuilder(column: $table.kcal, builder: (column) => column);

  GeneratedColumn<double> get carbG =>
      $composableBuilder(column: $table.carbG, builder: (column) => column);

  GeneratedColumn<double> get proteinG =>
      $composableBuilder(column: $table.proteinG, builder: (column) => column);

  GeneratedColumn<double> get fatG =>
      $composableBuilder(column: $table.fatG, builder: (column) => column);

  GeneratedColumn<String> get nameTkSnapshot => $composableBuilder(
    column: $table.nameTkSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nameRuSnapshot => $composableBuilder(
    column: $table.nameRuSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get portionTkSnapshot => $composableBuilder(
    column: $table.portionTkSnapshot,
    builder: (column) => column,
  );

  GeneratedColumn<String> get portionRuSnapshot => $composableBuilder(
    column: $table.portionRuSnapshot,
    builder: (column) => column,
  );
}

class $$FoodDiaryEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FoodDiaryEntriesTable,
          FoodDiaryEntry,
          $$FoodDiaryEntriesTableFilterComposer,
          $$FoodDiaryEntriesTableOrderingComposer,
          $$FoodDiaryEntriesTableAnnotationComposer,
          $$FoodDiaryEntriesTableCreateCompanionBuilder,
          $$FoodDiaryEntriesTableUpdateCompanionBuilder,
          (
            FoodDiaryEntry,
            BaseReferences<
              _$AppDatabase,
              $FoodDiaryEntriesTable,
              FoodDiaryEntry
            >,
          ),
          FoodDiaryEntry,
          PrefetchHooks Function()
        > {
  $$FoodDiaryEntriesTableTableManager(
    _$AppDatabase db,
    $FoodDiaryEntriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodDiaryEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodDiaryEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodDiaryEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> refType = const Value.absent(),
                Value<String> refId = const Value.absent(),
                Value<DateTime> consumedAt = const Value.absent(),
                Value<String> localDate = const Value.absent(),
                Value<String> mealType = const Value.absent(),
                Value<double> quantity = const Value.absent(),
                Value<double> grams = const Value.absent(),
                Value<double> kcal = const Value.absent(),
                Value<double> carbG = const Value.absent(),
                Value<double> proteinG = const Value.absent(),
                Value<double> fatG = const Value.absent(),
                Value<String> nameTkSnapshot = const Value.absent(),
                Value<String> nameRuSnapshot = const Value.absent(),
                Value<String> portionTkSnapshot = const Value.absent(),
                Value<String> portionRuSnapshot = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FoodDiaryEntriesCompanion(
                id: id,
                refType: refType,
                refId: refId,
                consumedAt: consumedAt,
                localDate: localDate,
                mealType: mealType,
                quantity: quantity,
                grams: grams,
                kcal: kcal,
                carbG: carbG,
                proteinG: proteinG,
                fatG: fatG,
                nameTkSnapshot: nameTkSnapshot,
                nameRuSnapshot: nameRuSnapshot,
                portionTkSnapshot: portionTkSnapshot,
                portionRuSnapshot: portionRuSnapshot,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String refType,
                required String refId,
                required DateTime consumedAt,
                required String localDate,
                required String mealType,
                required double quantity,
                required double grams,
                required double kcal,
                required double carbG,
                required double proteinG,
                required double fatG,
                required String nameTkSnapshot,
                required String nameRuSnapshot,
                required String portionTkSnapshot,
                required String portionRuSnapshot,
                Value<int> rowid = const Value.absent(),
              }) => FoodDiaryEntriesCompanion.insert(
                id: id,
                refType: refType,
                refId: refId,
                consumedAt: consumedAt,
                localDate: localDate,
                mealType: mealType,
                quantity: quantity,
                grams: grams,
                kcal: kcal,
                carbG: carbG,
                proteinG: proteinG,
                fatG: fatG,
                nameTkSnapshot: nameTkSnapshot,
                nameRuSnapshot: nameRuSnapshot,
                portionTkSnapshot: portionTkSnapshot,
                portionRuSnapshot: portionRuSnapshot,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FoodDiaryEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FoodDiaryEntriesTable,
      FoodDiaryEntry,
      $$FoodDiaryEntriesTableFilterComposer,
      $$FoodDiaryEntriesTableOrderingComposer,
      $$FoodDiaryEntriesTableAnnotationComposer,
      $$FoodDiaryEntriesTableCreateCompanionBuilder,
      $$FoodDiaryEntriesTableUpdateCompanionBuilder,
      (
        FoodDiaryEntry,
        BaseReferences<_$AppDatabase, $FoodDiaryEntriesTable, FoodDiaryEntry>,
      ),
      FoodDiaryEntry,
      PrefetchHooks Function()
    >;
typedef $$FoodFavoritesTableCreateCompanionBuilder =
    FoodFavoritesCompanion Function({
      required String id,
      required String refType,
      required String refId,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });
typedef $$FoodFavoritesTableUpdateCompanionBuilder =
    FoodFavoritesCompanion Function({
      Value<String> id,
      Value<String> refType,
      Value<String> refId,
      Value<DateTime> createdAt,
      Value<int> rowid,
    });

class $$FoodFavoritesTableFilterComposer
    extends Composer<_$AppDatabase, $FoodFavoritesTable> {
  $$FoodFavoritesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get refType => $composableBuilder(
    column: $table.refType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FoodFavoritesTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodFavoritesTable> {
  $$FoodFavoritesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get refType => $composableBuilder(
    column: $table.refType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FoodFavoritesTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodFavoritesTable> {
  $$FoodFavoritesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get refType =>
      $composableBuilder(column: $table.refType, builder: (column) => column);

  GeneratedColumn<String> get refId =>
      $composableBuilder(column: $table.refId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$FoodFavoritesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FoodFavoritesTable,
          FoodFavorite,
          $$FoodFavoritesTableFilterComposer,
          $$FoodFavoritesTableOrderingComposer,
          $$FoodFavoritesTableAnnotationComposer,
          $$FoodFavoritesTableCreateCompanionBuilder,
          $$FoodFavoritesTableUpdateCompanionBuilder,
          (
            FoodFavorite,
            BaseReferences<_$AppDatabase, $FoodFavoritesTable, FoodFavorite>,
          ),
          FoodFavorite,
          PrefetchHooks Function()
        > {
  $$FoodFavoritesTableTableManager(_$AppDatabase db, $FoodFavoritesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodFavoritesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodFavoritesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodFavoritesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> refType = const Value.absent(),
                Value<String> refId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FoodFavoritesCompanion(
                id: id,
                refType: refType,
                refId: refId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String refType,
                required String refId,
                Value<DateTime> createdAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FoodFavoritesCompanion.insert(
                id: id,
                refType: refType,
                refId: refId,
                createdAt: createdAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FoodFavoritesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FoodFavoritesTable,
      FoodFavorite,
      $$FoodFavoritesTableFilterComposer,
      $$FoodFavoritesTableOrderingComposer,
      $$FoodFavoritesTableAnnotationComposer,
      $$FoodFavoritesTableCreateCompanionBuilder,
      $$FoodFavoritesTableUpdateCompanionBuilder,
      (
        FoodFavorite,
        BaseReferences<_$AppDatabase, $FoodFavoritesTable, FoodFavorite>,
      ),
      FoodFavorite,
      PrefetchHooks Function()
    >;
typedef $$FastingSessionsTableCreateCompanionBuilder =
    FastingSessionsCompanion Function({
      required String id,
      required String protocol,
      required double targetHours,
      required DateTime startAt,
      Value<DateTime?> endAt,
      Value<bool> reachedGoal,
      Value<int> rowid,
    });
typedef $$FastingSessionsTableUpdateCompanionBuilder =
    FastingSessionsCompanion Function({
      Value<String> id,
      Value<String> protocol,
      Value<double> targetHours,
      Value<DateTime> startAt,
      Value<DateTime?> endAt,
      Value<bool> reachedGoal,
      Value<int> rowid,
    });

class $$FastingSessionsTableFilterComposer
    extends Composer<_$AppDatabase, $FastingSessionsTable> {
  $$FastingSessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get protocol => $composableBuilder(
    column: $table.protocol,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get targetHours => $composableBuilder(
    column: $table.targetHours,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startAt => $composableBuilder(
    column: $table.startAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endAt => $composableBuilder(
    column: $table.endAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get reachedGoal => $composableBuilder(
    column: $table.reachedGoal,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FastingSessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $FastingSessionsTable> {
  $$FastingSessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get protocol => $composableBuilder(
    column: $table.protocol,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get targetHours => $composableBuilder(
    column: $table.targetHours,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startAt => $composableBuilder(
    column: $table.startAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endAt => $composableBuilder(
    column: $table.endAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get reachedGoal => $composableBuilder(
    column: $table.reachedGoal,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FastingSessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FastingSessionsTable> {
  $$FastingSessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get protocol =>
      $composableBuilder(column: $table.protocol, builder: (column) => column);

  GeneratedColumn<double> get targetHours => $composableBuilder(
    column: $table.targetHours,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get startAt =>
      $composableBuilder(column: $table.startAt, builder: (column) => column);

  GeneratedColumn<DateTime> get endAt =>
      $composableBuilder(column: $table.endAt, builder: (column) => column);

  GeneratedColumn<bool> get reachedGoal => $composableBuilder(
    column: $table.reachedGoal,
    builder: (column) => column,
  );
}

class $$FastingSessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FastingSessionsTable,
          FastingSession,
          $$FastingSessionsTableFilterComposer,
          $$FastingSessionsTableOrderingComposer,
          $$FastingSessionsTableAnnotationComposer,
          $$FastingSessionsTableCreateCompanionBuilder,
          $$FastingSessionsTableUpdateCompanionBuilder,
          (
            FastingSession,
            BaseReferences<
              _$AppDatabase,
              $FastingSessionsTable,
              FastingSession
            >,
          ),
          FastingSession,
          PrefetchHooks Function()
        > {
  $$FastingSessionsTableTableManager(
    _$AppDatabase db,
    $FastingSessionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FastingSessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FastingSessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FastingSessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> protocol = const Value.absent(),
                Value<double> targetHours = const Value.absent(),
                Value<DateTime> startAt = const Value.absent(),
                Value<DateTime?> endAt = const Value.absent(),
                Value<bool> reachedGoal = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FastingSessionsCompanion(
                id: id,
                protocol: protocol,
                targetHours: targetHours,
                startAt: startAt,
                endAt: endAt,
                reachedGoal: reachedGoal,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String protocol,
                required double targetHours,
                required DateTime startAt,
                Value<DateTime?> endAt = const Value.absent(),
                Value<bool> reachedGoal = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => FastingSessionsCompanion.insert(
                id: id,
                protocol: protocol,
                targetHours: targetHours,
                startAt: startAt,
                endAt: endAt,
                reachedGoal: reachedGoal,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FastingSessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FastingSessionsTable,
      FastingSession,
      $$FastingSessionsTableFilterComposer,
      $$FastingSessionsTableOrderingComposer,
      $$FastingSessionsTableAnnotationComposer,
      $$FastingSessionsTableCreateCompanionBuilder,
      $$FastingSessionsTableUpdateCompanionBuilder,
      (
        FastingSession,
        BaseReferences<_$AppDatabase, $FastingSessionsTable, FastingSession>,
      ),
      FastingSession,
      PrefetchHooks Function()
    >;
typedef $$WeightEntriesTableCreateCompanionBuilder =
    WeightEntriesCompanion Function({
      required String id,
      required String localDate,
      required double kg,
      required DateTime recordedAt,
      Value<int> rowid,
    });
typedef $$WeightEntriesTableUpdateCompanionBuilder =
    WeightEntriesCompanion Function({
      Value<String> id,
      Value<String> localDate,
      Value<double> kg,
      Value<DateTime> recordedAt,
      Value<int> rowid,
    });

class $$WeightEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $WeightEntriesTable> {
  $$WeightEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get kg => $composableBuilder(
    column: $table.kg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WeightEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $WeightEntriesTable> {
  $$WeightEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get kg => $composableBuilder(
    column: $table.kg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WeightEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $WeightEntriesTable> {
  $$WeightEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get localDate =>
      $composableBuilder(column: $table.localDate, builder: (column) => column);

  GeneratedColumn<double> get kg =>
      $composableBuilder(column: $table.kg, builder: (column) => column);

  GeneratedColumn<DateTime> get recordedAt => $composableBuilder(
    column: $table.recordedAt,
    builder: (column) => column,
  );
}

class $$WeightEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WeightEntriesTable,
          WeightEntry,
          $$WeightEntriesTableFilterComposer,
          $$WeightEntriesTableOrderingComposer,
          $$WeightEntriesTableAnnotationComposer,
          $$WeightEntriesTableCreateCompanionBuilder,
          $$WeightEntriesTableUpdateCompanionBuilder,
          (
            WeightEntry,
            BaseReferences<_$AppDatabase, $WeightEntriesTable, WeightEntry>,
          ),
          WeightEntry,
          PrefetchHooks Function()
        > {
  $$WeightEntriesTableTableManager(_$AppDatabase db, $WeightEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WeightEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WeightEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WeightEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> localDate = const Value.absent(),
                Value<double> kg = const Value.absent(),
                Value<DateTime> recordedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WeightEntriesCompanion(
                id: id,
                localDate: localDate,
                kg: kg,
                recordedAt: recordedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String localDate,
                required double kg,
                required DateTime recordedAt,
                Value<int> rowid = const Value.absent(),
              }) => WeightEntriesCompanion.insert(
                id: id,
                localDate: localDate,
                kg: kg,
                recordedAt: recordedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WeightEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WeightEntriesTable,
      WeightEntry,
      $$WeightEntriesTableFilterComposer,
      $$WeightEntriesTableOrderingComposer,
      $$WeightEntriesTableAnnotationComposer,
      $$WeightEntriesTableCreateCompanionBuilder,
      $$WeightEntriesTableUpdateCompanionBuilder,
      (
        WeightEntry,
        BaseReferences<_$AppDatabase, $WeightEntriesTable, WeightEntry>,
      ),
      WeightEntry,
      PrefetchHooks Function()
    >;
typedef $$WaterLogTableCreateCompanionBuilder =
    WaterLogCompanion Function({
      required String localDate,
      Value<int> cups,
      Value<int> rowid,
    });
typedef $$WaterLogTableUpdateCompanionBuilder =
    WaterLogCompanion Function({
      Value<String> localDate,
      Value<int> cups,
      Value<int> rowid,
    });

class $$WaterLogTableFilterComposer
    extends Composer<_$AppDatabase, $WaterLogTable> {
  $$WaterLogTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cups => $composableBuilder(
    column: $table.cups,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WaterLogTableOrderingComposer
    extends Composer<_$AppDatabase, $WaterLogTable> {
  $$WaterLogTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get localDate => $composableBuilder(
    column: $table.localDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cups => $composableBuilder(
    column: $table.cups,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WaterLogTableAnnotationComposer
    extends Composer<_$AppDatabase, $WaterLogTable> {
  $$WaterLogTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get localDate =>
      $composableBuilder(column: $table.localDate, builder: (column) => column);

  GeneratedColumn<int> get cups =>
      $composableBuilder(column: $table.cups, builder: (column) => column);
}

class $$WaterLogTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WaterLogTable,
          WaterLogData,
          $$WaterLogTableFilterComposer,
          $$WaterLogTableOrderingComposer,
          $$WaterLogTableAnnotationComposer,
          $$WaterLogTableCreateCompanionBuilder,
          $$WaterLogTableUpdateCompanionBuilder,
          (
            WaterLogData,
            BaseReferences<_$AppDatabase, $WaterLogTable, WaterLogData>,
          ),
          WaterLogData,
          PrefetchHooks Function()
        > {
  $$WaterLogTableTableManager(_$AppDatabase db, $WaterLogTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WaterLogTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WaterLogTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WaterLogTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> localDate = const Value.absent(),
                Value<int> cups = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WaterLogCompanion(
                localDate: localDate,
                cups: cups,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String localDate,
                Value<int> cups = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WaterLogCompanion.insert(
                localDate: localDate,
                cups: cups,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WaterLogTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WaterLogTable,
      WaterLogData,
      $$WaterLogTableFilterComposer,
      $$WaterLogTableOrderingComposer,
      $$WaterLogTableAnnotationComposer,
      $$WaterLogTableCreateCompanionBuilder,
      $$WaterLogTableUpdateCompanionBuilder,
      (
        WaterLogData,
        BaseReferences<_$AppDatabase, $WaterLogTable, WaterLogData>,
      ),
      WaterLogData,
      PrefetchHooks Function()
    >;
typedef $$MetricGoalsTableCreateCompanionBuilder =
    MetricGoalsCompanion Function({
      Value<int> id,
      Value<double> calorieGoal,
      Value<int> stepsGoal,
      Value<int> waterGoal,
    });
typedef $$MetricGoalsTableUpdateCompanionBuilder =
    MetricGoalsCompanion Function({
      Value<int> id,
      Value<double> calorieGoal,
      Value<int> stepsGoal,
      Value<int> waterGoal,
    });

class $$MetricGoalsTableFilterComposer
    extends Composer<_$AppDatabase, $MetricGoalsTable> {
  $$MetricGoalsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get calorieGoal => $composableBuilder(
    column: $table.calorieGoal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stepsGoal => $composableBuilder(
    column: $table.stepsGoal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get waterGoal => $composableBuilder(
    column: $table.waterGoal,
    builder: (column) => ColumnFilters(column),
  );
}

class $$MetricGoalsTableOrderingComposer
    extends Composer<_$AppDatabase, $MetricGoalsTable> {
  $$MetricGoalsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get calorieGoal => $composableBuilder(
    column: $table.calorieGoal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stepsGoal => $composableBuilder(
    column: $table.stepsGoal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get waterGoal => $composableBuilder(
    column: $table.waterGoal,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$MetricGoalsTableAnnotationComposer
    extends Composer<_$AppDatabase, $MetricGoalsTable> {
  $$MetricGoalsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<double> get calorieGoal => $composableBuilder(
    column: $table.calorieGoal,
    builder: (column) => column,
  );

  GeneratedColumn<int> get stepsGoal =>
      $composableBuilder(column: $table.stepsGoal, builder: (column) => column);

  GeneratedColumn<int> get waterGoal =>
      $composableBuilder(column: $table.waterGoal, builder: (column) => column);
}

class $$MetricGoalsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $MetricGoalsTable,
          MetricGoal,
          $$MetricGoalsTableFilterComposer,
          $$MetricGoalsTableOrderingComposer,
          $$MetricGoalsTableAnnotationComposer,
          $$MetricGoalsTableCreateCompanionBuilder,
          $$MetricGoalsTableUpdateCompanionBuilder,
          (
            MetricGoal,
            BaseReferences<_$AppDatabase, $MetricGoalsTable, MetricGoal>,
          ),
          MetricGoal,
          PrefetchHooks Function()
        > {
  $$MetricGoalsTableTableManager(_$AppDatabase db, $MetricGoalsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$MetricGoalsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$MetricGoalsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$MetricGoalsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<double> calorieGoal = const Value.absent(),
                Value<int> stepsGoal = const Value.absent(),
                Value<int> waterGoal = const Value.absent(),
              }) => MetricGoalsCompanion(
                id: id,
                calorieGoal: calorieGoal,
                stepsGoal: stepsGoal,
                waterGoal: waterGoal,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<double> calorieGoal = const Value.absent(),
                Value<int> stepsGoal = const Value.absent(),
                Value<int> waterGoal = const Value.absent(),
              }) => MetricGoalsCompanion.insert(
                id: id,
                calorieGoal: calorieGoal,
                stepsGoal: stepsGoal,
                waterGoal: waterGoal,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$MetricGoalsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $MetricGoalsTable,
      MetricGoal,
      $$MetricGoalsTableFilterComposer,
      $$MetricGoalsTableOrderingComposer,
      $$MetricGoalsTableAnnotationComposer,
      $$MetricGoalsTableCreateCompanionBuilder,
      $$MetricGoalsTableUpdateCompanionBuilder,
      (
        MetricGoal,
        BaseReferences<_$AppDatabase, $MetricGoalsTable, MetricGoal>,
      ),
      MetricGoal,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$FoodCategoriesTableTableManager get foodCategories =>
      $$FoodCategoriesTableTableManager(_db, _db.foodCategories);
  $$FoodItemsTableTableManager get foodItems =>
      $$FoodItemsTableTableManager(_db, _db.foodItems);
  $$CustomFoodsTableTableManager get customFoods =>
      $$CustomFoodsTableTableManager(_db, _db.customFoods);
  $$FoodDiaryEntriesTableTableManager get foodDiaryEntries =>
      $$FoodDiaryEntriesTableTableManager(_db, _db.foodDiaryEntries);
  $$FoodFavoritesTableTableManager get foodFavorites =>
      $$FoodFavoritesTableTableManager(_db, _db.foodFavorites);
  $$FastingSessionsTableTableManager get fastingSessions =>
      $$FastingSessionsTableTableManager(_db, _db.fastingSessions);
  $$WeightEntriesTableTableManager get weightEntries =>
      $$WeightEntriesTableTableManager(_db, _db.weightEntries);
  $$WaterLogTableTableManager get waterLog =>
      $$WaterLogTableTableManager(_db, _db.waterLog);
  $$MetricGoalsTableTableManager get metricGoals =>
      $$MetricGoalsTableTableManager(_db, _db.metricGoals);
}
