// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Turkmen (`tk`).
class L10nTk extends L10n {
  L10nTk([String locale = 'tk']) : super(locale);

  @override
  String get appTitle => 'Saglykly ädim';

  @override
  String get tabToday => 'Şu gün';

  @override
  String get tabFood => 'Iýmit';

  @override
  String get tabFasting => 'Açlyk';

  @override
  String get tabProgress => 'Statistika';

  @override
  String get tabProfile => 'Profil';

  @override
  String get greetMorning => 'Ertiriňiz haýýrly';

  @override
  String get steps => 'Ädimler';

  @override
  String get goal => 'Maksat';

  @override
  String stepsGoal(String count) {
    return '$count ädim';
  }

  @override
  String get unitKm => 'km';

  @override
  String get unitKcal => 'kkal';

  @override
  String get unitKg => 'kg';

  @override
  String get water => 'Suw';

  @override
  String get waterUnit => 'käse';

  @override
  String waterCount(int n, int total) {
    return '$n / $total käse';
  }

  @override
  String get addAction => 'Goş';

  @override
  String get fastingInterval => 'Açlyk aralygy';

  @override
  String get remaining => 'galdy';

  @override
  String get weight => 'Agram';

  @override
  String weightDelta(String kg, int days) {
    return '$kg kg · $days gün';
  }

  @override
  String get calories => 'Kaloriýa';

  @override
  String remainingOf(String goal) {
    return 'galdy · $goal';
  }

  @override
  String get adLabel => 'Mahabat';

  @override
  String get addFood => 'Iýmit goş';

  @override
  String get searchHint => 'Gözle…';

  @override
  String get allLabel => 'Hemmesi';

  @override
  String get mealBreakfast => 'Ertirlik';

  @override
  String get mealLunch => 'Günortanlyk';

  @override
  String get mealSnack => 'Garbanmak';

  @override
  String get mealDinner => 'Agşamlyk';

  @override
  String get carb => 'Uglewod';

  @override
  String get protein => 'Belok';

  @override
  String get fat => 'Ýag';

  @override
  String get gramLabel => 'gram';

  @override
  String get householdLabel => 'käse / sany';

  @override
  String get savedMsg => 'Saklandy';

  @override
  String get undoLabel => 'Yza al';

  @override
  String get kcalShort => 'kkal';

  @override
  String get nothingFound => 'Hiç zat tapylmady';

  @override
  String get fastingChoose => 'Protokol saýla';

  @override
  String get fastingStart => 'Başla';

  @override
  String get fastingStop => 'Bes et';

  @override
  String get fastingActiveLabel => 'Açlyk dowam edýär';

  @override
  String get elapsed => 'geçdi';

  @override
  String get fastingStartedAt => 'Başlandy';

  @override
  String get fastingGoalTime => 'Maksat';

  @override
  String fastingWindow(String fast, String eat) {
    return '$fast sag açlyk · $eat sag iýmit';
  }

  @override
  String get fastingCustom => 'Özüm';

  @override
  String fastingCustomHours(String h) {
    return '$h sag açlyk';
  }

  @override
  String get fastingHistory => 'Geçmiş';

  @override
  String get fastingEmpty => 'Heniz açlyk ýazgyň ýok';

  @override
  String get fastingReached => 'Maksada ýetdiň';

  @override
  String get fastingStopTitle => 'Açlygy bes etmeli?';

  @override
  String get fastingStopBody => 'Häzirki ýazgy geçmişde saklanar.';

  @override
  String get cancelAction => 'Goýbolsun';

  @override
  String fastingDuration(int h, int m) {
    return '$h sag $m min';
  }

  @override
  String get hourShort => 'sag';

  @override
  String get dayUnit => 'gün';

  @override
  String daysCount(int n) {
    return '$n gün';
  }

  @override
  String get statAvgPerDay => 'Günde ortaça';

  @override
  String get statLoggedDays => 'Ýazgyly günler';

  @override
  String get statDaysFasted => 'Açlyk günleri';

  @override
  String get progressEmpty => 'Bu döwür üçin maglumat ýok';

  @override
  String get statCurrent => 'Häzirki';

  @override
  String get statChange => 'Üýtgeme';

  @override
  String get weightLogTitle => 'Agramyňy ýaz';

  @override
  String get weightEmpty => 'Agram ýazgysy ýok';
}
