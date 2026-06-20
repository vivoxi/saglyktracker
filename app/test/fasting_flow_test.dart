import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:saglykly_adim/core/db/database.dart';
import 'package:saglykly_adim/core/db/providers.dart';
import 'package:saglykly_adim/core/fallback_localizations.dart';
import 'package:saglykly_adim/features/fasting/fasting_screen.dart';
import 'package:saglykly_adim/l10n/l10n.dart';
import 'package:saglykly_adim/theme/karakum.dart';

void main() {
  test('fasting session lifecycle: start, active, end, history', () async {
    final db = AppDatabase(NativeDatabase.memory());

    expect(await db.activeFastOnce(), isNull);

    await db.startFast(
      FastingSessionsCompanion.insert(
        id: 'f1',
        protocol: '16:8',
        targetHours: 16,
        startAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
    );

    final active = await db.activeFastOnce();
    expect(active, isNotNull);
    expect(active!.protocol, '16:8');
    expect(active.endAt, isNull);

    await db.endFast(active.id, DateTime.now(), reachedGoal: false);

    expect(await db.activeFastOnce(), isNull);
    final history = await db.watchFastHistory().first;
    expect(history.length, 1);
    expect(history.first.endAt, isNotNull);

    await db.close();
  });

  testWidgets('inactive screen renders presets and Start begins a fast',
      (tester) async {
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
          home: const Scaffold(body: FastingScreen()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Presets are shown, no fast running yet.
    expect(find.text('16:8'), findsOneWidget);
    expect(find.text('18:6'), findsOneWidget);
    expect(find.text('Başla'), findsOneWidget);

    // Start the default (16:8) fast. The active-fast stream drives the rebuild
    // into the active state, so pump (not pumpAndSettle — the 1s ticker never
    // settles) to let the insert land and the stream emit.
    await tester.tap(find.text('Başla'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    // Active UI is now shown: the Stop button and the start/goal time card.
    expect(find.text('Bes et'), findsOneWidget);
    expect(find.text('Başlandy'.toUpperCase()), findsOneWidget);
    expect(find.text('Başla'), findsNothing);

    // The session is persisted as active (one-shot Future read — safe to await
    // inside testWidgets, unlike a stream that needs the pump loop).
    final active = await db.activeFastOnce();
    expect(active, isNotNull);
    expect(active!.protocol, '16:8');
    expect(active.targetHours, 16);

    // Tear down: dispose the tree (cancels the 1s ticker + drift debounce)
    // and close the db before the test ends.
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 50));
    await db.close();
  });
}
