import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

/// Turkmen ('tk') is not a locale shipped by `flutter_localizations`, so the
/// built-in Material/Cupertino widgets (date pickers, tooltips, etc.) have no
/// strings for it. These delegates serve Russian strings for those widgets when
/// the app locale is tk — the closest fit for the audience — while our own
/// [L10n] strings stay fully Turkmen.
const _fallback = Locale('ru');

class FallbackMaterialLocalizationsDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'tk';

  @override
  Future<MaterialLocalizations> load(Locale locale) =>
      GlobalMaterialLocalizations.delegate.load(_fallback);

  @override
  bool shouldReload(FallbackMaterialLocalizationsDelegate old) => false;
}

class FallbackCupertinoLocalizationsDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'tk';

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      GlobalCupertinoLocalizations.delegate.load(_fallback);

  @override
  bool shouldReload(FallbackCupertinoLocalizationsDelegate old) => false;
}

/// Material/Cupertino fallbacks to register *before* the generated delegates so
/// they take precedence for the tk locale.
const appFallbackDelegates = <LocalizationsDelegate<dynamic>>[
  FallbackMaterialLocalizationsDelegate(),
  FallbackCupertinoLocalizationsDelegate(),
];
