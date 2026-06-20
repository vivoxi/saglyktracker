import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'l10n_ru.dart';
import 'l10n_tk.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of L10n
/// returned by `L10n.of(context)`.
///
/// Applications need to include `L10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: L10n.localizationsDelegates,
///   supportedLocales: L10n.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the L10n.supportedLocales
/// property.
abstract class L10n {
  L10n(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static L10n of(BuildContext context) {
    return Localizations.of<L10n>(context, L10n)!;
  }

  static const LocalizationsDelegate<L10n> delegate = _L10nDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ru'),
    Locale('tk'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In tk, this message translates to:
  /// **'Saglykly ädim'**
  String get appTitle;

  /// No description provided for @tabToday.
  ///
  /// In tk, this message translates to:
  /// **'Şu gün'**
  String get tabToday;

  /// No description provided for @tabFood.
  ///
  /// In tk, this message translates to:
  /// **'Iýmit'**
  String get tabFood;

  /// No description provided for @tabFasting.
  ///
  /// In tk, this message translates to:
  /// **'Açlyk'**
  String get tabFasting;

  /// No description provided for @tabProgress.
  ///
  /// In tk, this message translates to:
  /// **'Statistika'**
  String get tabProgress;

  /// No description provided for @tabProfile.
  ///
  /// In tk, this message translates to:
  /// **'Profil'**
  String get tabProfile;

  /// No description provided for @greetMorning.
  ///
  /// In tk, this message translates to:
  /// **'Ertiriňiz haýýrly'**
  String get greetMorning;

  /// No description provided for @steps.
  ///
  /// In tk, this message translates to:
  /// **'Ädimler'**
  String get steps;

  /// No description provided for @goal.
  ///
  /// In tk, this message translates to:
  /// **'Maksat'**
  String get goal;

  /// No description provided for @stepsGoal.
  ///
  /// In tk, this message translates to:
  /// **'{count} ädim'**
  String stepsGoal(String count);

  /// No description provided for @unitKm.
  ///
  /// In tk, this message translates to:
  /// **'km'**
  String get unitKm;

  /// No description provided for @unitKcal.
  ///
  /// In tk, this message translates to:
  /// **'kkal'**
  String get unitKcal;

  /// No description provided for @unitKg.
  ///
  /// In tk, this message translates to:
  /// **'kg'**
  String get unitKg;

  /// No description provided for @water.
  ///
  /// In tk, this message translates to:
  /// **'Suw'**
  String get water;

  /// No description provided for @waterUnit.
  ///
  /// In tk, this message translates to:
  /// **'käse'**
  String get waterUnit;

  /// No description provided for @waterCount.
  ///
  /// In tk, this message translates to:
  /// **'{n} / {total} käse'**
  String waterCount(int n, int total);

  /// No description provided for @addAction.
  ///
  /// In tk, this message translates to:
  /// **'Goş'**
  String get addAction;

  /// No description provided for @fastingInterval.
  ///
  /// In tk, this message translates to:
  /// **'Açlyk aralygy'**
  String get fastingInterval;

  /// No description provided for @remaining.
  ///
  /// In tk, this message translates to:
  /// **'galdy'**
  String get remaining;

  /// No description provided for @weight.
  ///
  /// In tk, this message translates to:
  /// **'Agram'**
  String get weight;

  /// No description provided for @weightDelta.
  ///
  /// In tk, this message translates to:
  /// **'{kg} kg · {days} gün'**
  String weightDelta(String kg, int days);

  /// No description provided for @calories.
  ///
  /// In tk, this message translates to:
  /// **'Kaloriýa'**
  String get calories;

  /// No description provided for @remainingOf.
  ///
  /// In tk, this message translates to:
  /// **'galdy · {goal}'**
  String remainingOf(String goal);

  /// No description provided for @adLabel.
  ///
  /// In tk, this message translates to:
  /// **'Mahabat'**
  String get adLabel;

  /// No description provided for @addFood.
  ///
  /// In tk, this message translates to:
  /// **'Iýmit goş'**
  String get addFood;

  /// No description provided for @searchHint.
  ///
  /// In tk, this message translates to:
  /// **'Gözle…'**
  String get searchHint;

  /// No description provided for @allLabel.
  ///
  /// In tk, this message translates to:
  /// **'Hemmesi'**
  String get allLabel;

  /// No description provided for @mealBreakfast.
  ///
  /// In tk, this message translates to:
  /// **'Ertirlik'**
  String get mealBreakfast;

  /// No description provided for @mealLunch.
  ///
  /// In tk, this message translates to:
  /// **'Günortanlyk'**
  String get mealLunch;

  /// No description provided for @mealSnack.
  ///
  /// In tk, this message translates to:
  /// **'Garbanmak'**
  String get mealSnack;

  /// No description provided for @mealDinner.
  ///
  /// In tk, this message translates to:
  /// **'Agşamlyk'**
  String get mealDinner;

  /// No description provided for @carb.
  ///
  /// In tk, this message translates to:
  /// **'Uglewod'**
  String get carb;

  /// No description provided for @protein.
  ///
  /// In tk, this message translates to:
  /// **'Belok'**
  String get protein;

  /// No description provided for @fat.
  ///
  /// In tk, this message translates to:
  /// **'Ýag'**
  String get fat;

  /// No description provided for @gramLabel.
  ///
  /// In tk, this message translates to:
  /// **'gram'**
  String get gramLabel;

  /// No description provided for @householdLabel.
  ///
  /// In tk, this message translates to:
  /// **'käse / sany'**
  String get householdLabel;

  /// No description provided for @savedMsg.
  ///
  /// In tk, this message translates to:
  /// **'Saklandy'**
  String get savedMsg;

  /// No description provided for @undoLabel.
  ///
  /// In tk, this message translates to:
  /// **'Yza al'**
  String get undoLabel;

  /// No description provided for @kcalShort.
  ///
  /// In tk, this message translates to:
  /// **'kkal'**
  String get kcalShort;

  /// No description provided for @nothingFound.
  ///
  /// In tk, this message translates to:
  /// **'Hiç zat tapylmady'**
  String get nothingFound;

  /// No description provided for @fastingChoose.
  ///
  /// In tk, this message translates to:
  /// **'Protokol saýla'**
  String get fastingChoose;

  /// No description provided for @fastingStart.
  ///
  /// In tk, this message translates to:
  /// **'Başla'**
  String get fastingStart;

  /// No description provided for @fastingStop.
  ///
  /// In tk, this message translates to:
  /// **'Bes et'**
  String get fastingStop;

  /// No description provided for @fastingActiveLabel.
  ///
  /// In tk, this message translates to:
  /// **'Açlyk dowam edýär'**
  String get fastingActiveLabel;

  /// No description provided for @elapsed.
  ///
  /// In tk, this message translates to:
  /// **'geçdi'**
  String get elapsed;

  /// No description provided for @fastingStartedAt.
  ///
  /// In tk, this message translates to:
  /// **'Başlandy'**
  String get fastingStartedAt;

  /// No description provided for @fastingGoalTime.
  ///
  /// In tk, this message translates to:
  /// **'Maksat'**
  String get fastingGoalTime;

  /// No description provided for @fastingWindow.
  ///
  /// In tk, this message translates to:
  /// **'{fast} sag açlyk · {eat} sag iýmit'**
  String fastingWindow(String fast, String eat);

  /// No description provided for @fastingCustom.
  ///
  /// In tk, this message translates to:
  /// **'Özüm'**
  String get fastingCustom;

  /// No description provided for @fastingCustomHours.
  ///
  /// In tk, this message translates to:
  /// **'{h} sag açlyk'**
  String fastingCustomHours(String h);

  /// No description provided for @fastingHistory.
  ///
  /// In tk, this message translates to:
  /// **'Geçmiş'**
  String get fastingHistory;

  /// No description provided for @fastingEmpty.
  ///
  /// In tk, this message translates to:
  /// **'Heniz açlyk ýazgyň ýok'**
  String get fastingEmpty;

  /// No description provided for @fastingReached.
  ///
  /// In tk, this message translates to:
  /// **'Maksada ýetdiň'**
  String get fastingReached;

  /// No description provided for @fastingStopTitle.
  ///
  /// In tk, this message translates to:
  /// **'Açlygy bes etmeli?'**
  String get fastingStopTitle;

  /// No description provided for @fastingStopBody.
  ///
  /// In tk, this message translates to:
  /// **'Häzirki ýazgy geçmişde saklanar.'**
  String get fastingStopBody;

  /// No description provided for @cancelAction.
  ///
  /// In tk, this message translates to:
  /// **'Goýbolsun'**
  String get cancelAction;

  /// No description provided for @fastingDuration.
  ///
  /// In tk, this message translates to:
  /// **'{h} sag {m} min'**
  String fastingDuration(int h, int m);

  /// No description provided for @hourShort.
  ///
  /// In tk, this message translates to:
  /// **'sag'**
  String get hourShort;

  /// No description provided for @dayUnit.
  ///
  /// In tk, this message translates to:
  /// **'gün'**
  String get dayUnit;

  /// No description provided for @daysCount.
  ///
  /// In tk, this message translates to:
  /// **'{n} gün'**
  String daysCount(int n);

  /// No description provided for @statAvgPerDay.
  ///
  /// In tk, this message translates to:
  /// **'Günde ortaça'**
  String get statAvgPerDay;

  /// No description provided for @statLoggedDays.
  ///
  /// In tk, this message translates to:
  /// **'Ýazgyly günler'**
  String get statLoggedDays;

  /// No description provided for @statDaysFasted.
  ///
  /// In tk, this message translates to:
  /// **'Açlyk günleri'**
  String get statDaysFasted;

  /// No description provided for @progressEmpty.
  ///
  /// In tk, this message translates to:
  /// **'Bu döwür üçin maglumat ýok'**
  String get progressEmpty;

  /// No description provided for @statCurrent.
  ///
  /// In tk, this message translates to:
  /// **'Häzirki'**
  String get statCurrent;

  /// No description provided for @statChange.
  ///
  /// In tk, this message translates to:
  /// **'Üýtgeme'**
  String get statChange;

  /// No description provided for @weightLogTitle.
  ///
  /// In tk, this message translates to:
  /// **'Agramyňy ýaz'**
  String get weightLogTitle;

  /// No description provided for @weightEmpty.
  ///
  /// In tk, this message translates to:
  /// **'Agram ýazgysy ýok'**
  String get weightEmpty;
}

class _L10nDelegate extends LocalizationsDelegate<L10n> {
  const _L10nDelegate();

  @override
  Future<L10n> load(Locale locale) {
    return SynchronousFuture<L10n>(lookupL10n(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ru', 'tk'].contains(locale.languageCode);

  @override
  bool shouldReload(_L10nDelegate old) => false;
}

L10n lookupL10n(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ru':
      return L10nRu();
    case 'tk':
      return L10nTk();
  }

  throw FlutterError(
    'L10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
