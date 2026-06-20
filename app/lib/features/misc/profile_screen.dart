import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/app_state.dart';
import '../../core/db/providers.dart';
import '../../core/metric_goals.dart';
import '../../theme/karakum.dart';
import '../../widgets/karakum_card.dart';

/// Minimal Profile for this milestone — carries the real language and theme
/// controls (they belong here per the plan, not as dev-only chrome).
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final k = context.karakum;
    final locale = ref.watch(localeProvider);
    final platformBrightness = MediaQuery.platformBrightnessOf(context);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        KarakumCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CardLabel('Dil · Язык'),
              const SizedBox(height: 12),
              Row(
                children: [
                  _Choice(
                    label: 'Türkmençe',
                    selected: locale.languageCode == 'tk',
                    onTap: () => ref
                        .read(localeProvider.notifier)
                        .set(const Locale('tk')),
                  ),
                  const SizedBox(width: 8),
                  _Choice(
                    label: 'Русский',
                    selected: locale.languageCode == 'ru',
                    onTap: () => ref
                        .read(localeProvider.notifier)
                        .set(const Locale('ru')),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        const _GoalsCard(),
        const SizedBox(height: 12),
        KarakumCard(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Garaňky görnüş · Тёмная тема',
                style: TextStyle(fontSize: 14, color: k.ink),
              ),
              Switch(
                value: Theme.of(context).brightness == Brightness.dark,
                activeThumbColor: k.green,
                onChanged: (_) => ref
                    .read(themeModeProvider.notifier)
                    .toggle(platformBrightness),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _GoalsCard extends ConsumerStatefulWidget {
  const _GoalsCard();

  @override
  ConsumerState<_GoalsCard> createState() => _GoalsCardState();
}

class _GoalsCardState extends ConsumerState<_GoalsCard> {
  late final TextEditingController _caloriesController;
  late final TextEditingController _stepsController;
  late final TextEditingController _waterController;
  late final FocusNode _caloriesFocus;
  late final FocusNode _stepsFocus;
  late final FocusNode _waterFocus;
  Timer? _saveTimer;
  MetricGoalValues? _syncedGoals;

  @override
  void initState() {
    super.initState();
    _caloriesController = TextEditingController();
    _stepsController = TextEditingController();
    _waterController = TextEditingController();
    _caloriesFocus = FocusNode();
    _stepsFocus = FocusNode();
    _waterFocus = FocusNode();
  }

  @override
  void dispose() {
    _saveTimer?.cancel();
    _caloriesController.dispose();
    _stepsController.dispose();
    _waterController.dispose();
    _caloriesFocus.dispose();
    _stepsFocus.dispose();
    _waterFocus.dispose();
    super.dispose();
  }

  void _sync(MetricGoalValues goals) {
    if (_syncedGoals == goals) return;
    _syncedGoals = goals;
    _setIfIdle(
      _caloriesController,
      _caloriesFocus,
      goals.calorieGoal.round().toString(),
    );
    _setIfIdle(_stepsController, _stepsFocus, goals.stepsGoal.toString());
    _setIfIdle(_waterController, _waterFocus, goals.waterGoal.toString());
  }

  void _setIfIdle(
    TextEditingController controller,
    FocusNode focus,
    String text,
  ) {
    if (focus.hasFocus || controller.text == text) return;
    controller.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }

  void _scheduleSave() {
    _saveTimer?.cancel();
    _saveTimer = Timer(const Duration(milliseconds: 350), _save);
  }

  Future<void> _save() async {
    final calories = int.tryParse(_caloriesController.text);
    final steps = int.tryParse(_stepsController.text);
    final water = int.tryParse(_waterController.text);
    if (calories == null || steps == null || water == null) return;
    if (calories < 1 || steps < 1 || water < 1) return;

    await ref
        .read(databaseProvider)
        .setMetricGoals(
          calorieGoal: calories.clamp(1, 20000).toDouble(),
          stepsGoal: steps.clamp(1, 100000).toInt(),
          waterGoal: water.clamp(1, 40).toInt(),
        );
  }

  @override
  Widget build(BuildContext context) {
    final goals = metricGoalsOrDefault(ref.watch(metricGoalsProvider));
    _sync(goals);

    return KarakumCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CardLabel('Gündelik maksatlar · Цели на день'),
          const SizedBox(height: 12),
          _GoalField(
            icon: Icons.local_fire_department_outlined,
            label: 'Kaloriýa · Калории',
            unit: 'kkal · ккал',
            controller: _caloriesController,
            focusNode: _caloriesFocus,
            maxLength: 5,
            onChanged: _scheduleSave,
          ),
          const SizedBox(height: 10),
          _GoalField(
            icon: Icons.directions_walk_rounded,
            label: 'Ädimler · Шаги',
            unit: 'ädim · шаги',
            controller: _stepsController,
            focusNode: _stepsFocus,
            maxLength: 6,
            onChanged: _scheduleSave,
          ),
          const SizedBox(height: 10),
          _GoalField(
            icon: Icons.water_drop_outlined,
            label: 'Suw · Вода',
            unit: 'käse · стак.',
            controller: _waterController,
            focusNode: _waterFocus,
            maxLength: 2,
            onChanged: _scheduleSave,
          ),
        ],
      ),
    );
  }
}

class _GoalField extends StatelessWidget {
  const _GoalField({
    required this.icon,
    required this.label,
    required this.unit,
    required this.controller,
    required this.focusNode,
    required this.maxLength,
    required this.onChanged,
  });

  final IconData icon;
  final String label;
  final String unit;
  final TextEditingController controller;
  final FocusNode focusNode;
  final int maxLength;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    return Row(
      children: [
        Icon(icon, size: 20, color: k.green),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: TextStyle(fontSize: 13.5, color: k.ink)),
              const SizedBox(height: 2),
              Text(unit, style: TextStyle(fontSize: 11.5, color: k.muted)),
            ],
          ),
        ),
        const SizedBox(width: 12),
        SizedBox(
          width: 94,
          child: TextField(
            controller: controller,
            focusNode: focusNode,
            onChanged: (_) => onChanged(),
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: k.ink,
            ),
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(maxLength),
            ],
            decoration: InputDecoration(
              isDense: true,
              counterText: '',
              filled: true,
              fillColor: k.canvas,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 10,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: k.line),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: k.green),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _Choice extends StatelessWidget {
  const _Choice({
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(13),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 11),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? k.green : k.canvas,
            borderRadius: BorderRadius.circular(13),
            border: Border.all(color: selected ? k.green : k.line),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              color: selected ? k.onAccent : k.muted,
            ),
          ),
        ),
      ),
    );
  }
}
