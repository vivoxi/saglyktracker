import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/app_state.dart';
import 'core/db/database.dart';
import 'core/db/food_seed.dart';
import 'core/db/providers.dart';
import 'core/fallback_localizations.dart';
import 'features/shell/app_shell.dart';
import 'l10n/l10n.dart';
import 'theme/karakum.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final db = AppDatabase();

  // Paint immediately; seed the food database in the background so storage
  // init never blocks first frame. The diary stream and search reflect the
  // data as soon as it lands.
  _seedInBackground(db);

  runApp(
    ProviderScope(
      overrides: [databaseProvider.overrideWithValue(db)],
      child: const SaglyklyAdimApp(),
    ),
  );
}

Future<void> _seedInBackground(AppDatabase db) async {
  try {
    final csv = await rootBundle.loadString('assets/foods_tk_v1.csv');
    await seedFoodDatabase(db, csv);
  } catch (e, st) {
    debugPrint('Food seed skipped: $e\n$st');
  }
}

class SaglyklyAdimApp extends ConsumerWidget {
  const SaglyklyAdimApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp(
      title: 'Saglykly ädim',
      debugShowCheckedModeBanner: false,
      theme: KarakumTheme.light(),
      darkTheme: KarakumTheme.dark(),
      themeMode: themeMode,
      locale: locale,
      localizationsDelegates: [
        ...appFallbackDelegates,
        ...L10n.localizationsDelegates,
      ],
      supportedLocales: L10n.supportedLocales,
      home: const AppShell(),
    );
  }
}
