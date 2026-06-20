import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../core/app_state.dart';
import '../../core/date_format.dart';
import '../../core/db/database.dart';
import '../../core/db/providers.dart';
import '../../l10n/l10n.dart';
import '../../theme/karakum.dart';
import '../../widgets/karakum_card.dart';
import '../../widgets/progress_ring.dart';
import 'fasting_providers.dart';

const _uuid = Uuid();

Duration _hoursToDuration(double hours) =>
    Duration(milliseconds: (hours * 3600 * 1000).round());

/// HH:MM:SS, used for the live countdown.
String _fmtHms(Duration d) {
  d = d.isNegative ? Duration.zero : d;
  String two(int n) => n.toString().padLeft(2, '0');
  return '${two(d.inHours)}:${two(d.inMinutes % 60)}:${two(d.inSeconds % 60)}';
}

/// Wall-clock HH:MM for start/end times.
String _fmtClock(DateTime d) =>
    '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

class FastingScreen extends ConsumerWidget {
  const FastingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final active = ref.watch(activeFastProvider);
    return active.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('$e')),
      data: (session) =>
          session == null ? const _InactiveFasting() : _ActiveFasting(session),
    );
  }
}

// ---------------------------------------------------------------- inactive

class _InactiveFasting extends ConsumerStatefulWidget {
  const _InactiveFasting();

  @override
  ConsumerState<_InactiveFasting> createState() => _InactiveFastingState();
}

class _InactiveFastingState extends ConsumerState<_InactiveFasting> {
  int _selected = 1; // 16:8 by default
  bool _customMode = false;
  double _customHours = 16;

  Future<void> _start() async {
    final db = ref.read(databaseProvider);
    final code = _customMode ? 'custom' : fastingPlans[_selected].code;
    final hours = _customMode
        ? _customHours
        : fastingPlans[_selected].fastHours;
    await db.startFast(
      FastingSessionsCompanion.insert(
        id: _uuid.v4(),
        protocol: code,
        targetHours: hours,
        startAt: DateTime.now(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = L10n.of(context);
    final k = context.karakum;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: [
        Text(t.tabFasting, style: KarakumTheme.serif(size: 24, color: k.ink)),
        const SizedBox(height: 2),
        Text(t.fastingChoose, style: TextStyle(fontSize: 13, color: k.muted)),
        const SizedBox(height: 16),
        Row(
          children: [
            for (var i = 0; i < 2; i++)
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: i == 0 ? 11 : 0),
                  child: _PlanCard(
                    plan: fastingPlans[i],
                    selected: !_customMode && _selected == i,
                    onTap: () => setState(() {
                      _customMode = false;
                      _selected = i;
                    }),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 11),
        Row(
          children: [
            for (var i = 2; i < 4; i++)
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: i == 2 ? 11 : 0),
                  child: _PlanCard(
                    plan: fastingPlans[i],
                    selected: !_customMode && _selected == i,
                    onTap: () => setState(() {
                      _customMode = false;
                      _selected = i;
                    }),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 11),
        _CustomCard(
          selected: _customMode,
          hours: _customHours,
          onSelect: () => setState(() => _customMode = true),
          onStep: (d) => setState(() {
            _customMode = true;
            _customHours = (_customHours + d).clamp(1, 23);
          }),
        ),
        const SizedBox(height: 20),
        SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: k.green,
              foregroundColor: k.onAccent,
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            onPressed: _start,
            icon: const Icon(Icons.play_arrow_rounded, size: 22),
            label: Text(
              t.fastingStart,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
          ),
        ),
        const SizedBox(height: 26),
        _History(t: t),
      ],
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    required this.plan,
    required this.selected,
    required this.onTap,
  });
  final FastingPlan plan;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = L10n.of(context);
    final k = context.karakum;
    return KarakumCard(
      onTap: onTap,
      minHeight: 92,
      borderColor: selected ? k.green : k.line,
      padding: const EdgeInsets.fromLTRB(15, 13, 15, 13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            plan.code,
            style: KarakumTheme.serif(
              size: 24,
              color: selected ? k.green : k.ink,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            t.fastingWindow(
              plan.fastHours.round().toString(),
              plan.eatHours.round().toString(),
            ),
            style: TextStyle(fontSize: 11.5, color: k.muted),
          ),
        ],
      ),
    );
  }
}

class _CustomCard extends StatelessWidget {
  const _CustomCard({
    required this.selected,
    required this.hours,
    required this.onSelect,
    required this.onStep,
  });
  final bool selected;
  final double hours;
  final VoidCallback onSelect;
  final ValueChanged<double> onStep;

  @override
  Widget build(BuildContext context) {
    final t = L10n.of(context);
    final k = context.karakum;
    return KarakumCard(
      onTap: onSelect,
      borderColor: selected ? k.green : k.line,
      padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.fastingCustom,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: selected ? k.green : k.ink,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  t.fastingCustomHours(hours.round().toString()),
                  style: TextStyle(fontSize: 11.5, color: k.muted),
                ),
              ],
            ),
          ),
          _MiniStep(icon: Icons.remove, onTap: () => onStep(-1)),
          const SizedBox(width: 8),
          SizedBox(
            width: 30,
            child: Text(
              hours.round().toString(),
              textAlign: TextAlign.center,
              style: KarakumTheme.serif(size: 20, color: k.ink),
            ),
          ),
          const SizedBox(width: 8),
          _MiniStep(icon: Icons.add, onTap: () => onStep(1)),
        ],
      ),
    );
  }
}

class _MiniStep extends StatelessWidget {
  const _MiniStep({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(11),
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: k.canvas,
          borderRadius: BorderRadius.circular(11),
          border: Border.all(color: k.line),
        ),
        child: Icon(icon, size: 18, color: k.green),
      ),
    );
  }
}

// ------------------------------------------------------------------ active

class _ActiveFasting extends ConsumerStatefulWidget {
  const _ActiveFasting(this.session);
  final FastingSession session;

  @override
  ConsumerState<_ActiveFasting> createState() => _ActiveFastingState();
}

class _ActiveFastingState extends ConsumerState<_ActiveFasting> {
  Timer? _ticker;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(
      const Duration(seconds: 1),
      (_) => setState(() {}),
    );
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  Future<void> _stop() async {
    final t = L10n.of(context);
    final k = context.karakum;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: k.surface,
        title: Text(
          t.fastingStopTitle,
          style: TextStyle(color: k.ink, fontSize: 17),
        ),
        content: Text(
          t.fastingStopBody,
          style: TextStyle(color: k.muted, fontSize: 14),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(t.cancelAction, style: TextStyle(color: k.muted)),
          ),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(t.fastingStop, style: TextStyle(color: k.green)),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    final s = widget.session;
    final now = DateTime.now();
    final reached =
        now.difference(s.startAt) >= _hoursToDuration(s.targetHours);
    await ref.read(databaseProvider).endFast(s.id, now, reachedGoal: reached);
  }

  @override
  Widget build(BuildContext context) {
    final t = L10n.of(context);
    final k = context.karakum;
    final s = widget.session;
    final target = _hoursToDuration(s.targetHours);
    final now = DateTime.now();
    final elapsed = now.difference(s.startAt);
    final remaining = target - elapsed;
    final reached = remaining <= Duration.zero;
    final fraction = target.inSeconds == 0
        ? 0.0
        : (elapsed.inSeconds / target.inSeconds).clamp(0.0, 1.0);
    final targetEnd = s.startAt.add(target);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: [
        Text(t.tabFasting, style: KarakumTheme.serif(size: 24, color: k.ink)),
        const SizedBox(height: 2),
        Text(
          s.protocol == 'custom'
              ? t.fastingCustomHours(s.targetHours.round().toString())
              : t.fastingActiveLabel,
          style: TextStyle(fontSize: 13, color: k.muted),
        ),
        const SizedBox(height: 22),
        Center(
          child: ProgressRing(
            fraction: fraction,
            size: 232,
            stroke: 12,
            big: reached ? _fmtHms(elapsed) : _fmtHms(remaining),
            sub: reached ? t.elapsed : t.remaining,
            bigSize: 34,
            subSize: 12,
          ),
        ),
        const SizedBox(height: 10),
        if (reached)
          Center(
            child: Text(
              t.fastingReached,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: k.green,
              ),
            ),
          ),
        const SizedBox(height: 22),
        KarakumCard(
          child: Row(
            children: [
              Expanded(
                child: _TimePoint(
                  label: t.fastingStartedAt,
                  value: _fmtClock(s.startAt),
                ),
              ),
              Container(width: 1, height: 34, color: k.line),
              Expanded(
                child: _TimePoint(
                  label: t.fastingGoalTime,
                  value: _fmtClock(targetEnd),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: k.terracotta,
              side: BorderSide(color: k.terracotta.withValues(alpha: 0.55)),
              padding: const EdgeInsets.symmetric(vertical: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            onPressed: _stop,
            icon: const Icon(Icons.stop_rounded, size: 22),
            label: Text(
              t.fastingStop,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
            ),
          ),
        ),
        const SizedBox(height: 26),
        _History(t: t),
      ],
    );
  }
}

class _TimePoint extends StatelessWidget {
  const _TimePoint({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    return Column(
      children: [
        Text(
          label.toUpperCase(),
          style: TextStyle(fontSize: 10.5, letterSpacing: 0.5, color: k.muted),
        ),
        const SizedBox(height: 4),
        Text(value, style: KarakumTheme.serif(size: 19, color: k.ink)),
      ],
    );
  }
}

// ------------------------------------------------------------------ history

class _History extends ConsumerWidget {
  const _History({required this.t});
  final L10n t;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final k = context.karakum;
    final isRu = ref.watch(localeProvider).languageCode == 'ru';
    final history = ref.watch(fastHistoryProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CardLabel(t.fastingHistory),
        const SizedBox(height: 10),
        history.when(
          loading: () => const SizedBox.shrink(),
          error: (e, _) => Text('$e', style: TextStyle(color: k.muted)),
          data: (sessions) {
            if (sessions.isEmpty) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  t.fastingEmpty,
                  style: TextStyle(fontSize: 13, color: k.muted),
                ),
              );
            }
            return Column(
              children: [
                for (final s in sessions)
                  _HistoryRow(session: s, isRu: isRu, t: t),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _HistoryRow extends StatelessWidget {
  const _HistoryRow({
    required this.session,
    required this.isRu,
    required this.t,
  });
  final FastingSession session;
  final bool isRu;
  final L10n t;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    final dur = (session.endAt ?? session.startAt).difference(session.startAt);
    final h = dur.inHours;
    final m = dur.inMinutes % 60;
    return Container(
      margin: const EdgeInsets.only(bottom: 7),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: k.surface,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: k.line),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  formatDayMonth(session.startAt, isRu),
                  style: TextStyle(fontSize: 14, color: k.ink),
                ),
                const SizedBox(height: 2),
                Text(
                  '${_fmtClock(session.startAt)} – ${_fmtClock(session.endAt ?? session.startAt)}',
                  style: TextStyle(fontSize: 12, color: k.muted),
                ),
              ],
            ),
          ),
          if (session.reachedGoal)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Icon(Icons.check_circle_outline, size: 17, color: k.green),
            ),
          Text(
            t.fastingDuration(h, m),
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: k.ink,
            ),
          ),
        ],
      ),
    );
  }
}
