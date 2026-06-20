import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/format.dart';
import '../../core/metric_goals.dart';
import '../../l10n/l10n.dart';
import '../../theme/karakum.dart';
import '../../widgets/karakum_card.dart';
import 'progress_providers.dart';

const _chartHeight = 184.0;

class ProgressScreen extends ConsumerStatefulWidget {
  const ProgressScreen({super.key});

  @override
  ConsumerState<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends ConsumerState<ProgressScreen> {
  ProgressMetric _metric = ProgressMetric.calories;
  int _days = 7;

  @override
  Widget build(BuildContext context) {
    final t = L10n.of(context);
    final k = context.karakum;
    final metric = _metric;
    final goals = metricGoalsOrDefault(ref.watch(metricGoalsProvider));
    final series = switch (metric) {
      ProgressMetric.calories => ref.watch(caloriesSeriesProvider(_days)),
      ProgressMetric.fasting => ref.watch(fastingSeriesProvider(_days)),
      ProgressMetric.weight => ref.watch(weightSeriesProvider(_days)),
    };

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: [
        Text(t.tabProgress, style: KarakumTheme.serif(size: 24, color: k.ink)),
        const SizedBox(height: 14),
        _Segmented(
          options: [t.calories, t.tabFasting, t.weight],
          index: metric.index,
          onSelect: (i) => setState(() => _metric = ProgressMetric.values[i]),
        ),
        const SizedBox(height: 10),
        _Segmented(
          options: [t.daysCount(7), t.daysCount(30)],
          index: _days == 7 ? 0 : 1,
          onSelect: (i) => setState(() => _days = i == 0 ? 7 : 30),
        ),
        const SizedBox(height: 16),
        series.when(
          loading: () => const Padding(
            padding: EdgeInsets.symmetric(vertical: 60),
            child: Center(child: CircularProgressIndicator()),
          ),
          error: (e, _) => Text('$e', style: TextStyle(color: k.muted)),
          data: (days) {
            final logged = days.where((d) => d.value > 0).toList();
            if (logged.isEmpty) return _EmptyState(t: t);
            final isWeight = metric == ProgressMetric.weight;
            return Column(
              children: [
                if (isWeight)
                  _WeightSummaryCard(
                    current: logged.last.value,
                    change: logged.last.value - logged.first.value,
                    t: t,
                  )
                else
                  _SummaryCard(
                    isCalories: metric == ProgressMetric.calories,
                    avg:
                        logged.fold<double>(0, (s, d) => s + d.value) /
                        logged.length,
                    loggedDays: logged.length,
                    t: t,
                  ),
                const SizedBox(height: 12),
                if (isWeight)
                  _LineChartCard(data: days)
                else
                  _ChartCard(
                    data: days,
                    isCalories: metric == ProgressMetric.calories,
                    calorieGoal: goals.calorieGoal,
                    t: t,
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _Segmented extends StatelessWidget {
  const _Segmented({
    required this.options,
    required this.index,
    required this.onSelect,
  });
  final List<String> options;
  final int index;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: k.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: k.line),
      ),
      child: Row(
        children: [
          for (var i = 0; i < options.length; i++)
            Expanded(
              child: GestureDetector(
                onTap: () => onSelect(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 160),
                  padding: const EdgeInsets.symmetric(vertical: 9),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: i == index ? k.green : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    options[i],
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: i == index
                          ? FontWeight.w600
                          : FontWeight.w400,
                      color: i == index ? k.onAccent : k.muted,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.isCalories,
    required this.avg,
    required this.loggedDays,
    required this.t,
  });
  final bool isCalories;
  final double avg;
  final int loggedDays;
  final L10n t;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    final avgValue = isCalories ? fmtInt(avg) : fmtDec(avg, digits: 1);
    final avgUnit = isCalories ? t.kcalShort : t.hourShort;
    return KarakumCard(
      child: Row(
        children: [
          Expanded(
            child: _Stat(
              caption: t.statAvgPerDay,
              value: avgValue,
              unit: avgUnit,
            ),
          ),
          Container(width: 1, height: 38, color: k.line),
          Expanded(
            child: _Stat(
              caption: isCalories ? t.statLoggedDays : t.statDaysFasted,
              value: loggedDays.toString(),
              unit: t.dayUnit,
            ),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.caption, required this.value, required this.unit});
  final String caption;
  final String value;
  final String unit;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    return Column(
      children: [
        Text(
          caption.toUpperCase(),
          style: TextStyle(fontSize: 10.5, letterSpacing: 0.5, color: k.muted),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          textBaseline: TextBaseline.alphabetic,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          children: [
            Text(value, style: KarakumTheme.serif(size: 23, color: k.ink)),
            const SizedBox(width: 4),
            Text(unit, style: TextStyle(fontSize: 12, color: k.muted)),
          ],
        ),
      ],
    );
  }
}

class _ChartCard extends StatelessWidget {
  const _ChartCard({
    required this.data,
    required this.isCalories,
    required this.calorieGoal,
    required this.t,
  });
  final List<DayValue> data;
  final bool isCalories;
  final double calorieGoal;
  final L10n t;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    final goal = isCalories ? calorieGoal : null;
    final maxVal = data.fold<double>(0, (m, d) => math.max(m, d.value));
    final scaleMax = math.max(maxVal, goal ?? 0) * 1.12;
    final days = data.length;
    final goalBottom = (goal != null && scaleMax > 0)
        ? _chartHeight * (goal / scaleMax)
        : 0.0;

    return KarakumCard(
      padding: const EdgeInsets.fromLTRB(14, 16, 14, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: _chartHeight,
            child: Stack(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    for (var i = 0; i < days; i++)
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: days > 10 ? 1.5 : 4,
                          ),
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: FractionallySizedBox(
                              widthFactor: 1,
                              heightFactor: scaleMax == 0
                                  ? 0
                                  : (data[i].value == 0
                                        ? 0
                                        : math.max(
                                            0.012,
                                            data[i].value / scaleMax,
                                          )),
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: k.macroCarb,
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(5),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                if (goal != null)
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: goalBottom,
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 1,
                            color: k.muted.withValues(alpha: 0.4),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${t.goal} ${fmtInt(goal)}',
                          style: TextStyle(fontSize: 10.5, color: k.muted),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              for (var i = 0; i < days; i++)
                Expanded(
                  child: Text(
                    _label(i, days, data[i].date),
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 10, color: k.muted),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  String _label(int i, int days, DateTime date) {
    if (days <= 10) return '${date.day}';
    // Thin out labels on the 30-day view.
    if (i == 0 || i == days - 1 || i % 5 == 0) return '${date.day}';
    return '';
  }
}

class _WeightSummaryCard extends StatelessWidget {
  const _WeightSummaryCard({
    required this.current,
    required this.change,
    required this.t,
  });
  final double current;
  final double change;
  final L10n t;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    final changeText = '${change < 0 ? '−' : '+'}${fmtDec(change.abs())}';
    return KarakumCard(
      child: Row(
        children: [
          Expanded(
            child: _Stat(
              caption: t.statCurrent,
              value: fmtDec(current),
              unit: t.unitKg,
            ),
          ),
          Container(width: 1, height: 38, color: k.line),
          Expanded(
            child: _Stat(
              caption: t.statChange,
              value: changeText,
              unit: t.unitKg,
            ),
          ),
        ],
      ),
    );
  }
}

/// Weight over time as a connected line (zoomed y-axis), since weight varies
/// little relative to its absolute value and bars-from-zero would look flat.
class _LineChartCard extends StatelessWidget {
  const _LineChartCard({required this.data});
  final List<DayValue> data;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    final present = [
      for (final d in data)
        if (d.value > 0) d.value,
    ];
    final lo = present.reduce((a, b) => a < b ? a : b);
    final hi = present.reduce((a, b) => a > b ? a : b);
    final days = data.length;

    return KarakumCard(
      padding: const EdgeInsets.fromLTRB(14, 16, 14, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: _chartHeight,
            width: double.infinity,
            child: CustomPaint(
              painter: _LinePainter(
                data: data,
                lo: lo,
                hi: hi,
                line: k.terracotta,
                dot: k.terracotta,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              for (var i = 0; i < days; i++)
                Expanded(
                  child: Text(
                    _lineLabel(i, days, data[i].date),
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 10, color: k.muted),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  String _lineLabel(int i, int days, DateTime date) {
    if (days <= 10) return '${date.day}';
    if (i == 0 || i == days - 1 || i % 5 == 0) return '${date.day}';
    return '';
  }
}

class _LinePainter extends CustomPainter {
  _LinePainter({
    required this.data,
    required this.lo,
    required this.hi,
    required this.line,
    required this.dot,
  });
  final List<DayValue> data;
  final double lo;
  final double hi;
  final Color line;
  final Color dot;

  @override
  void paint(Canvas canvas, Size size) {
    final span = (hi - lo).abs();
    final n = data.length;
    double xFor(int i) => n <= 1 ? size.width / 2 : size.width * i / (n - 1);
    double yFor(double v) {
      final norm = span < 0.001 ? 0.5 : (v - lo) / span;
      return size.height - (0.14 + norm * 0.72) * size.height;
    }

    final points = <Offset>[
      for (var i = 0; i < n; i++)
        if (data[i].value > 0) Offset(xFor(i), yFor(data[i].value)),
    ];
    if (points.isEmpty) return;

    final linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = line;
    if (points.length >= 2) {
      final path = Path()..moveTo(points.first.dx, points.first.dy);
      for (final p in points.skip(1)) {
        path.lineTo(p.dx, p.dy);
      }
      canvas.drawPath(path, linePaint);
    }

    final dotPaint = Paint()..color = dot;
    for (final p in points) {
      canvas.drawCircle(p, 3.5, dotPaint);
    }
  }

  @override
  bool shouldRepaint(_LinePainter old) =>
      old.data != data || old.lo != lo || old.hi != hi || old.line != line;
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.t});
  final L10n t;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Column(
        children: [
          Icon(Icons.insights_outlined, size: 30, color: k.terracotta),
          const SizedBox(height: 12),
          Text(
            t.progressEmpty,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: k.muted),
          ),
        ],
      ),
    );
  }
}
