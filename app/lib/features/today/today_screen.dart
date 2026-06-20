import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../core/app_state.dart';
import '../../core/date_format.dart';
import '../../core/db/database.dart';
import '../../core/db/providers.dart';
import '../../core/format.dart';
import '../../core/metric_goals.dart';
import '../../l10n/l10n.dart';
import '../../theme/karakum.dart';
import '../../widgets/gul_watermark.dart';
import '../../widgets/karakum_card.dart';
import '../../widgets/progress_ring.dart';
import '../fasting/fasting_providers.dart';
import 'health_steps.dart';
import 'today_providers.dart';

// Real step count comes from Health Connect / HealthKit via todayStepsProvider.
// This is the fallback shown when the platform health store is unavailable or
// permission isn't granted (e.g. emulators with no step source).
const _steps = 7842;

// Distance/energy are derived from the step count (average stride ~0.762 m;
// a rough activity-energy factor). Approximate by nature — informational only.
String _stepsKm(int steps) => fmtDec(steps * 0.000762);
int _stepsKcal(int steps) => (steps * 0.04).round();

const _uuid = Uuid();

String _signedKg(double delta) =>
    '${delta < 0 ? '−' : '+'}${fmtDec(delta.abs())}';

class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = L10n.of(context);
    final isRu = ref.watch(localeProvider).languageCode == 'ru';
    final name = isRu ? 'Сулейман' : 'Süleýman';
    final dateLine = '${formatFullDate(DateTime.now(), isRu)} · $name';

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        _Header(greeting: t.greetMorning, sub: dateLine),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 2, 16, 12),
          child: _StepsHero(t: t),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _WaterCard(t: t)),
                  const SizedBox(width: 11),
                  Expanded(child: _FastingCard(t: t)),
                ],
              ),
              const SizedBox(height: 11),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _WeightCard(t: t)),
                  const SizedBox(width: 11),
                  Expanded(child: _CaloriesCard(t: t)),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        _AdFooter(label: t.adLabel),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.greeting, required this.sub});
  final String greeting;
  final String sub;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
      child: ClipRect(
        child: Stack(
          children: [
            Positioned(top: -26, right: -26, child: const GulWatermark()),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        greeting,
                        style: KarakumTheme.serif(size: 25, color: k.ink),
                      ),
                      const SizedBox(height: 4),
                      Text(sub, style: TextStyle(fontSize: 13, color: k.muted)),
                    ],
                  ),
                ),
                CircleAvatar(
                  radius: 20,
                  backgroundColor: k.green,
                  child: Text(
                    'S',
                    style: TextStyle(
                      color: k.onAccent,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StepsHero extends ConsumerWidget {
  const _StepsHero({required this.t});
  final L10n t;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final k = context.karakum;
    final goals = metricGoalsOrDefault(ref.watch(metricGoalsProvider));
    final stepsValue = ref.watch(todayStepsProvider).value;
    // Real steps when the health store has them; otherwise the sample fallback.
    final steps = stepsValue ?? _steps;
    return KarakumCard(
      // No reading yet → tapping connects to the platform health store
      // (prompts for permission), then refreshes.
      onTap: stepsValue != null
          ? null
          : () async {
              await ref.read(healthStepsServiceProvider).connectAndRead();
              ref.invalidate(todayStepsProvider);
            },
      child: Row(
        children: [
          ProgressRing(
            fraction: steps / goals.stepsGoal,
            size: 128,
            big: fmtInt(steps),
            sub: t.steps,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CardLabel(t.goal),
                  const SizedBox(height: 2),
                  Text(
                    t.stepsGoal(fmtInt(goals.stepsGoal)),
                    style: KarakumTheme.serif(size: 17, color: k.ink),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      _MiniStat(value: _stepsKm(steps), label: t.unitKm),
                      const SizedBox(width: 22),
                      _MiniStat(value: '${_stepsKcal(steps)}', label: t.unitKcal),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({required this.value, required this.label});
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: KarakumTheme.serif(size: 19, color: k.ink)),
        Text(label, style: TextStyle(fontSize: 12, color: k.muted)),
      ],
    );
  }
}

class _WaterCard extends ConsumerWidget {
  const _WaterCard({required this.t});
  final L10n t;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final k = context.karakum;
    final cups = ref.watch(todayWaterProvider).value ?? 0;
    final goals = metricGoalsOrDefault(ref.watch(metricGoalsProvider));
    final waterGoal = goals.waterGoal;
    return KarakumCard(
      minHeight: 116,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CardLabel(t.water),
          const SizedBox(height: 5),
          RichText(
            text: TextSpan(
              text: '$cups / $waterGoal ',
              style: KarakumTheme.serif(size: 21, color: k.ink),
              children: [
                TextSpan(
                  text: t.waterUnit,
                  style: TextStyle(
                    fontSize: 12,
                    color: k.muted,
                    fontFamily: 'Hanken Grotesk',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 9),
          Row(
            children: List.generate(
              waterGoal,
              (i) => Expanded(
                child: Container(
                  height: 16,
                  margin: EdgeInsets.only(left: i == 0 ? 0 : 4),
                  decoration: BoxDecoration(
                    color: i < cups ? k.green : k.line,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 11),
          _TextAction(
            icon: Icons.add,
            label: t.addAction,
            onTap: () => ref
                .read(databaseProvider)
                .setWaterCups(todayString(), cups + 1),
          ),
        ],
      ),
    );
  }
}

class _FastingCard extends ConsumerWidget {
  const _FastingCard({required this.t});
  final L10n t;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final k = context.karakum;
    final active = ref.watch(activeFastProvider).value;

    void goToFasting() => ref.read(selectedTabProvider.notifier).select(2);

    return KarakumCard(
      onTap: goToFasting,
      minHeight: 116,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CardLabel(t.fastingInterval),
          const SizedBox(height: 8),
          if (active == null)
            Row(
              children: [
                ProgressRing(
                  fraction: 0,
                  size: 58,
                  stroke: 7,
                  color: k.terracotta,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    t.fastingStart,
                    style: TextStyle(
                      fontSize: 13,
                      color: k.green,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            )
          else
            _ActiveFastSummary(t: t, session: active),
        ],
      ),
    );
  }
}

class _ActiveFastSummary extends StatelessWidget {
  const _ActiveFastSummary({required this.t, required this.session});
  final L10n t;
  final FastingSession session;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    final target = Duration(
      milliseconds: (session.targetHours * 3600 * 1000).round(),
    );
    final elapsed = DateTime.now().difference(session.startAt);
    final remaining = target - elapsed;
    final reached = remaining <= Duration.zero;
    final fraction = target.inSeconds == 0
        ? 0.0
        : elapsed.inSeconds / target.inSeconds;
    final r = reached ? Duration.zero : remaining;
    final remLabel =
        '${r.inHours}:${(r.inMinutes % 60).toString().padLeft(2, '0')}';

    return Row(
      children: [
        ProgressRing(
          fraction: fraction.clamp(0.0, 1.0),
          size: 58,
          stroke: 7,
          color: k.terracotta,
          big: session.protocol == 'custom' ? null : session.protocol,
          bigSize: 13,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                reached ? t.fastingReached : remLabel,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: KarakumTheme.serif(size: 20, color: k.ink),
              ),
              Text(
                reached ? '' : t.remaining,
                style: TextStyle(fontSize: 12, color: k.muted),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _WeightCard extends ConsumerWidget {
  const _WeightCard({required this.t});
  final L10n t;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final k = context.karakum;
    final latest = ref.watch(latestWeightProvider).value;
    final recent = ref.watch(recentWeightsProvider).value ?? const [];

    String? deltaText;
    if (recent.length >= 2) {
      final delta = recent.last.kg - recent.first.kg;
      final days = recent.last.recordedAt
          .difference(recent.first.recordedAt)
          .inDays;
      deltaText = t.weightDelta(_signedKg(delta), days < 1 ? 1 : days);
    }

    return KarakumCard(
      minHeight: 116,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CardLabel(t.weight),
              InkWell(
                onTap: () => showWeightSheet(context, ref, latest?.kg),
                child: Icon(Icons.add, size: 18, color: k.green),
              ),
            ],
          ),
          const SizedBox(height: 4),
          if (latest == null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                t.weightEmpty,
                style: TextStyle(fontSize: 13, color: k.muted),
              ),
            )
          else ...[
            RichText(
              text: TextSpan(
                text: '${fmtDec(latest.kg)} ',
                style: KarakumTheme.serif(size: 23, color: k.ink),
                children: [
                  TextSpan(
                    text: t.unitKg,
                    style: TextStyle(
                      fontSize: 13,
                      color: k.muted,
                      fontFamily: 'Hanken Grotesk',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 34,
              child: CustomPaint(
                size: const Size(double.infinity, 34),
                painter: _SparklinePainter(
                  values: [for (final w in recent) w.kg],
                  color: k.terracotta,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              deltaText ?? '',
              style: TextStyle(fontSize: 12, color: k.muted),
            ),
          ],
        ],
      ),
    );
  }
}

class _CaloriesCard extends ConsumerWidget {
  const _CaloriesCard({required this.t});
  final L10n t;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final k = context.karakum;
    final kcal = ref.watch(todayCaloriesProvider).value ?? 0;
    final goals = metricGoalsOrDefault(ref.watch(metricGoalsProvider));
    return KarakumCard(
      onTap: () => ref.read(selectedTabProvider.notifier).select(1),
      minHeight: 116,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CardLabel(t.calories),
          const SizedBox(height: 8),
          Row(
            children: [
              ProgressRing(
                fraction: kcal / goals.calorieGoal,
                size: 58,
                stroke: 7,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      fmtInt(kcal),
                      style: KarakumTheme.serif(size: 20, color: k.ink),
                    ),
                    Text(
                      t.remainingOf(fmtInt(goals.calorieGoal)),
                      style: TextStyle(fontSize: 12, color: k.muted),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TextAction extends StatelessWidget {
  const _TextAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    return InkWell(
      onTap: onTap,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 17, color: k.green),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              color: k.green,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _AdFooter extends StatelessWidget {
  const _AdFooter({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: k.line, style: BorderStyle.solid),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label.toUpperCase(),
            style: TextStyle(fontSize: 10, letterSpacing: 1, color: k.muted),
          ),
          Text('— — —', style: TextStyle(fontSize: 12, color: k.muted)),
        ],
      ),
    );
  }
}

class _SparklinePainter extends CustomPainter {
  _SparklinePainter({required this.values, required this.color});
  final List<double> values;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) return;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = color;

    final lo = values.reduce((a, b) => a < b ? a : b);
    final hi = values.reduce((a, b) => a > b ? a : b);
    final span = (hi - lo).abs();

    double yFor(double v) {
      if (span < 0.001) return size.height / 2; // flat line when no variation
      // Higher weight sits higher on the chart (smaller y), with padding.
      final norm = (v - lo) / span;
      return size.height - (0.15 + norm * 0.7) * size.height;
    }

    if (values.length == 1) {
      final y = size.height / 2;
      canvas.drawLine(
        Offset(size.width * 0.4, y),
        Offset(size.width * 0.6, y),
        paint,
      );
      return;
    }

    final path = Path();
    for (var i = 0; i < values.length; i++) {
      final x = size.width * i / (values.length - 1);
      final y = yFor(values[i]);
      i == 0 ? path.moveTo(x, y) : path.lineTo(x, y);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_SparklinePainter old) =>
      old.color != color || old.values != values;
}

// ---- Weight entry sheet ----

void showWeightSheet(BuildContext context, WidgetRef ref, double? current) {
  final k = context.karakum;
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: k.canvas,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
    ),
    builder: (_) => _WeightSheet(current: current),
  );
}

class _WeightSheet extends ConsumerStatefulWidget {
  const _WeightSheet({this.current});
  final double? current;

  @override
  ConsumerState<_WeightSheet> createState() => _WeightSheetState();
}

class _WeightSheetState extends ConsumerState<_WeightSheet> {
  late final TextEditingController _ctrl = TextEditingController(
    text: widget.current == null ? '' : fmtDec(widget.current!),
  );

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final kg = double.tryParse(_ctrl.text.replaceAll(',', '.'));
    if (kg == null || kg <= 0) return;
    final navigator = Navigator.of(context);
    final now = DateTime.now();
    await ref
        .read(databaseProvider)
        .addWeight(
          WeightEntriesCompanion.insert(
            id: _uuid.v4(),
            localDate: todayString(),
            kg: kg,
            recordedAt: now,
          ),
        );
    if (mounted) navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    final t = L10n.of(context);
    final k = context.karakum;
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(top: 4, bottom: 16),
                decoration: BoxDecoration(
                  color: k.line,
                  borderRadius: BorderRadius.circular(9),
                ),
              ),
            ),
            Text(
              t.weightLogTitle,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: k.ink,
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: SizedBox(
                width: 150,
                child: TextField(
                  controller: _ctrl,
                  autofocus: true,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  textAlign: TextAlign.center,
                  style: KarakumTheme.serif(size: 26, color: k.ink),
                  decoration: InputDecoration(
                    suffixText: t.unitKg,
                    filled: true,
                    fillColor: k.surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: k.line),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: k.line),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: k.green),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: k.green,
                foregroundColor: k.onAccent,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: _save,
              child: Text(
                t.addAction,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
