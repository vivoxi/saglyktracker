import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// App locale. Turkmen is the default; the whole UI swaps between tk/ru and is
/// never mixed on one screen.
class LocaleController extends Notifier<Locale> {
  @override
  Locale build() => const Locale('tk');

  void set(Locale locale) => state = locale;
  void toggle() =>
      state = state.languageCode == 'tk' ? const Locale('ru') : const Locale('tk');
}

final localeProvider =
    NotifierProvider<LocaleController, Locale>(LocaleController.new);

class ThemeModeController extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ThemeMode.system;

  void set(ThemeMode mode) => state = mode;
  void toggle(Brightness platform) {
    final isDark = state == ThemeMode.dark ||
        (state == ThemeMode.system && platform == Brightness.dark);
    state = isDark ? ThemeMode.light : ThemeMode.dark;
  }
}

final themeModeProvider =
    NotifierProvider<ThemeModeController, ThemeMode>(ThemeModeController.new);

/// The selected bottom-nav tab (0=Today, 1=Food, 2=Fasting, 3=Progress,
/// 4=Profile). Exposed so dashboard cards can deep-link to their tab.
class TabController extends Notifier<int> {
  @override
  int build() => 0;

  void select(int index) => state = index;
}

final selectedTabProvider =
    NotifierProvider<TabController, int>(TabController.new);
