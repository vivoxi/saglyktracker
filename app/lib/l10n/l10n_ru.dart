// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class L10nRu extends L10n {
  L10nRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Saglykly ädim';

  @override
  String get tabToday => 'Сегодня';

  @override
  String get tabFood => 'Еда';

  @override
  String get tabFasting => 'Голодание';

  @override
  String get tabProgress => 'Прогресс';

  @override
  String get tabProfile => 'Профиль';

  @override
  String get greetMorning => 'Доброе утро';

  @override
  String get steps => 'Шаги';

  @override
  String get goal => 'Цель';

  @override
  String stepsGoal(String count) {
    return '$count шагов';
  }

  @override
  String get unitKm => 'км';

  @override
  String get unitKcal => 'ккал';

  @override
  String get unitKg => 'кг';

  @override
  String get water => 'Вода';

  @override
  String get waterUnit => 'стак.';

  @override
  String waterCount(int n, int total) {
    return '$n / $total стак.';
  }

  @override
  String get addAction => 'Добавить';

  @override
  String get fastingInterval => 'Голодание';

  @override
  String get remaining => 'осталось';

  @override
  String get weight => 'Вес';

  @override
  String weightDelta(String kg, int days) {
    return '$kg кг · $days дн.';
  }

  @override
  String get calories => 'Калории';

  @override
  String remainingOf(String goal) {
    return 'осталось · $goal';
  }

  @override
  String get adLabel => 'Реклама';

  @override
  String get addFood => 'Добавить еду';

  @override
  String get searchHint => 'Поиск…';

  @override
  String get allLabel => 'Все';

  @override
  String get mealBreakfast => 'Завтрак';

  @override
  String get mealLunch => 'Обед';

  @override
  String get mealSnack => 'Перекус';

  @override
  String get mealDinner => 'Ужин';

  @override
  String get carb => 'Углеводы';

  @override
  String get protein => 'Белки';

  @override
  String get fat => 'Жиры';

  @override
  String get gramLabel => 'грамм';

  @override
  String get householdLabel => 'пиала / шт';

  @override
  String get savedMsg => 'Сохранено';

  @override
  String get undoLabel => 'Отмена';

  @override
  String get kcalShort => 'ккал';

  @override
  String get nothingFound => 'Ничего не найдено';

  @override
  String get fastingChoose => 'Выберите протокол';

  @override
  String get fastingStart => 'Начать';

  @override
  String get fastingStop => 'Остановить';

  @override
  String get fastingActiveLabel => 'Идёт голодание';

  @override
  String get elapsed => 'прошло';

  @override
  String get fastingStartedAt => 'Начало';

  @override
  String get fastingGoalTime => 'Цель';

  @override
  String fastingWindow(String fast, String eat) {
    return '$fast ч голод · $eat ч еда';
  }

  @override
  String get fastingCustom => 'Свой';

  @override
  String fastingCustomHours(String h) {
    return '$h ч голодания';
  }

  @override
  String get fastingHistory => 'История';

  @override
  String get fastingEmpty => 'Записей о голодании пока нет';

  @override
  String get fastingReached => 'Цель достигнута';

  @override
  String get fastingStopTitle => 'Остановить голодание?';

  @override
  String get fastingStopBody => 'Текущая сессия сохранится в истории.';

  @override
  String get cancelAction => 'Отмена';

  @override
  String fastingDuration(int h, int m) {
    return '$h ч $m мин';
  }

  @override
  String get hourShort => 'ч';

  @override
  String get dayUnit => 'дн.';

  @override
  String daysCount(int n) {
    return '$n дн.';
  }

  @override
  String get statAvgPerDay => 'В среднем в день';

  @override
  String get statLoggedDays => 'Дней с записями';

  @override
  String get statDaysFasted => 'Дней голодания';

  @override
  String get progressEmpty => 'Нет данных за этот период';

  @override
  String get statCurrent => 'Сейчас';

  @override
  String get statChange => 'Изменение';

  @override
  String get weightLogTitle => 'Запишите вес';

  @override
  String get weightEmpty => 'Нет записей веса';
}
