import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:saglykly_adim/core/db/database.dart';
import 'package:saglykly_adim/core/db/providers.dart';
import 'package:saglykly_adim/core/fallback_localizations.dart';
import 'package:saglykly_adim/features/shell/app_shell.dart';
import 'package:saglykly_adim/l10n/l10n.dart';
import 'package:saglykly_adim/theme/karakum.dart';

void main() {
  testWidgets('app shell renders the Today tab', (tester) async {
    final db = AppDatabase(NativeDatabase.memory());

    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: MaterialApp(
          locale: const Locale('tk'),
          theme: KarakumTheme.light(),
          localizationsDelegates: [
            ...appFallbackDelegates,
            ...L10n.localizationsDelegates,
          ],
          supportedLocales: L10n.supportedLocales,
          home: const AppShell(),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('Ertiriňiz haýýrly'), findsOneWidget);

    // Dispose the tree (cancels the dashboard's drift watch timers) and close
    // the db before the test ends.
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 50));
    await db.close();
  });
}
