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
import '../../widgets/karakum_card.dart';
import '../../widgets/progress_ring.dart';
import 'food_providers.dart';

const _carbGoal = 250.0, _proteinGoal = 100.0, _fatGoal = 65.0;
const _uuid = Uuid();

String mealLabel(L10n t, String meal) => switch (meal) {
  'breakfast' => t.mealBreakfast,
  'lunch' => t.mealLunch,
  'snack' => t.mealSnack,
  _ => t.mealDinner,
};

/// Seed portion labels bake in the count (e.g. "1 sany", "1 tarelka"). Strip it
/// so we can render "{quantity} {unit}" cleanly.
String portionUnit(String portion) =>
    portion.replaceFirst(RegExp(r'^\s*\d+([.,]\d+)?\s*'), '').trim();

class FoodScreen extends ConsumerWidget {
  const FoodScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = L10n.of(context);
    final k = context.karakum;
    final diary = ref.watch(diaryProvider);

    return Column(
      children: [
        const _DateHeader(),
        Expanded(
          child: diary.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('$e')),
            data: (entries) => _FoodBody(t: t, entries: entries),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
          child: SizedBox(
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
              onPressed: () => showSearchSheet(context, ref, 'dinner'),
              icon: const Icon(Icons.add, size: 20),
              label: Text(
                t.addFood,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _DateHeader extends ConsumerWidget {
  const _DateHeader();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final k = context.karakum;
    final isRu = ref.watch(localeProvider).languageCode == 'ru';
    final date = ref.watch(foodDateProvider);
    final dateLabel = formatDayMonth(date, isRu);
    final weekdayLabel = weekdayName(date.weekday, isRu);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _RoundIconButton(
            icon: Icons.chevron_left,
            onTap: () => ref.read(foodDateProvider.notifier).shift(-1),
          ),
          Column(
            children: [
              Text(
                dateLabel,
                style: KarakumTheme.serif(size: 17, color: k.ink),
              ),
              Text(
                weekdayLabel,
                style: TextStyle(fontSize: 12, color: k.muted),
              ),
            ],
          ),
          _RoundIconButton(
            icon: Icons.chevron_right,
            onTap: () => ref.read(foodDateProvider.notifier).shift(1),
          ),
        ],
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(13),
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: k.surface,
          borderRadius: BorderRadius.circular(13),
          border: Border.all(color: k.line),
        ),
        child: Icon(icon, size: 20, color: k.green),
      ),
    );
  }
}

class _FoodBody extends ConsumerWidget {
  const _FoodBody({required this.t, required this.entries});
  final L10n t;
  final List<FoodDiaryEntry> entries;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isRu = ref.watch(localeProvider).languageCode == 'ru';
    final goals = metricGoalsOrDefault(ref.watch(metricGoalsProvider));
    var kcal = 0.0, carb = 0.0, protein = 0.0, fat = 0.0;
    for (final e in entries) {
      kcal += e.kcal;
      carb += e.carbG;
      protein += e.proteinG;
      fat += e.fatG;
    }

    return ListView(
      padding: const EdgeInsets.only(bottom: 8),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 2, 16, 12),
          child: _SummaryCard(
            t: t,
            kcal: kcal,
            calorieGoal: goals.calorieGoal,
            carb: carb,
            protein: protein,
            fat: fat,
          ),
        ),
        for (final meal in mealTypes)
          _MealSection(
            t: t,
            isRu: isRu,
            meal: meal,
            entries: entries.where((e) => e.mealType == meal).toList(),
          ),
      ],
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.t,
    required this.kcal,
    required this.calorieGoal,
    required this.carb,
    required this.protein,
    required this.fat,
  });
  final L10n t;
  final double calorieGoal;
  final double kcal, carb, protein, fat;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    return KarakumCard(
      child: Row(
        children: [
          ProgressRing(
            fraction: kcal / calorieGoal,
            size: 120,
            big: fmtInt(kcal),
            sub: t.remaining,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              children: [
                _MacroBar(
                  label: t.carb,
                  value: carb,
                  goal: _carbGoal,
                  color: k.macroCarb,
                ),
                const SizedBox(height: 10),
                _MacroBar(
                  label: t.protein,
                  value: protein,
                  goal: _proteinGoal,
                  color: k.macroProtein,
                ),
                const SizedBox(height: 10),
                _MacroBar(
                  label: t.fat,
                  value: fat,
                  goal: _fatGoal,
                  color: k.macroFat,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MacroBar extends StatelessWidget {
  const _MacroBar({
    required this.label,
    required this.value,
    required this.goal,
    required this.color,
  });
  final String label;
  final double value;
  final double goal;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: TextStyle(fontSize: 12, color: k.muted)),
            Text(
              '${value.round()} g',
              style: TextStyle(fontSize: 12, color: k.ink),
            ),
          ],
        ),
        const SizedBox(height: 5),
        ClipRRect(
          borderRadius: BorderRadius.circular(9),
          child: LinearProgressIndicator(
            value: (value / goal).clamp(0, 1),
            minHeight: 6,
            backgroundColor: k.line,
            valueColor: AlwaysStoppedAnimation(color),
          ),
        ),
      ],
    );
  }
}

class _MealSection extends ConsumerWidget {
  const _MealSection({
    required this.t,
    required this.isRu,
    required this.meal,
    required this.entries,
  });
  final L10n t;
  final bool isRu;
  final String meal;
  final List<FoodDiaryEntry> entries;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final k = context.karakum;
    final mealKcal = entries.fold<double>(0, (s, e) => s + e.kcal);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(2, 12, 2, 7),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  mealLabel(t, meal),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: k.ink,
                  ),
                ),
                Row(
                  children: [
                    Text(
                      '${fmtInt(mealKcal)} ${t.kcalShort}',
                      style: TextStyle(fontSize: 12.5, color: k.muted),
                    ),
                    const SizedBox(width: 11),
                    InkWell(
                      onTap: () => showSearchSheet(context, ref, meal),
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: k.canvas,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: k.line),
                        ),
                        child: Icon(Icons.add, size: 17, color: k.green),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          for (final e in entries) _DiaryRow(entry: e, isRu: isRu),
        ],
      ),
    );
  }
}

class _DiaryRow extends ConsumerWidget {
  const _DiaryRow({required this.entry, required this.isRu});
  final FoodDiaryEntry entry;
  final bool isRu;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final k = context.karakum;
    final name = isRu ? entry.nameRuSnapshot : entry.nameTkSnapshot;
    final portion = isRu ? entry.portionRuSnapshot : entry.portionTkSnapshot;
    final qtyText = entry.quantity == entry.quantity.roundToDouble()
        ? entry.quantity.round().toString()
        : fmtDec(entry.quantity);
    return Dismissible(
      key: ValueKey(entry.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => ref.read(databaseProvider).deleteDiaryEntry(entry.id),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.only(bottom: 7),
        decoration: BoxDecoration(
          color: k.terracotta.withValues(alpha: 0.18),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Icon(Icons.delete_outline, color: k.terracotta),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 7),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        decoration: BoxDecoration(
          color: k.surface,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: k.line),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: TextStyle(fontSize: 14, color: k.ink)),
                  const SizedBox(height: 2),
                  Text(
                    '$qtyText ${portionUnit(portion)} · ${entry.grams.round()} g',
                    style: TextStyle(fontSize: 12, color: k.muted),
                  ),
                ],
              ),
            ),
            Text(
              fmtInt(entry.kcal),
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w600,
                color: k.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---- Sheets ----

Future<void> showSearchSheet(
  BuildContext context,
  WidgetRef ref,
  String meal,
) async {
  final k = context.karakum;
  final food = await showModalBottomSheet<FoodItem>(
    context: context,
    isScrollControlled: true,
    backgroundColor: k.canvas,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
    ),
    builder: (_) => _SearchSheet(meal: meal),
  );
  if (food != null && context.mounted) {
    showPortionSheet(context, ref, food, meal);
  }
}

class _SearchSheet extends ConsumerStatefulWidget {
  const _SearchSheet({required this.meal});
  final String meal;

  @override
  ConsumerState<_SearchSheet> createState() => _SearchSheetState();
}

class _SearchSheetState extends ConsumerState<_SearchSheet> {
  String _query = '';
  late Future<List<FoodItem>> _results;

  @override
  void initState() {
    super.initState();
    _results = ref.read(databaseProvider).searchFoods('');
  }

  void _onSearch(String q) {
    setState(() {
      _query = q;
      _results = ref.read(databaseProvider).searchFoods(q);
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = L10n.of(context);
    final k = context.karakum;
    final isRu = ref.watch(localeProvider).languageCode == 'ru';
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.72,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: Column(
            children: [
              _Grab(),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  t.addFood,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: k.ink,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              TextField(
                autofocus: false,
                onChanged: _onSearch,
                style: TextStyle(color: k.ink),
                decoration: InputDecoration(
                  hintText: t.searchHint,
                  hintStyle: TextStyle(color: k.muted),
                  filled: true,
                  fillColor: k.surface,
                  prefixIcon: Icon(Icons.search, color: k.muted),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(13),
                    borderSide: BorderSide(color: k.line),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(13),
                    borderSide: BorderSide(color: k.line),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(13),
                    borderSide: BorderSide(color: k.green),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  (_query.isEmpty ? t.allLabel : t.allLabel).toUpperCase(),
                  style: TextStyle(
                    fontSize: 11,
                    letterSpacing: 0.6,
                    color: k.muted,
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Expanded(
                child: FutureBuilder<List<FoodItem>>(
                  future: _results,
                  builder: (context, snap) {
                    final items = snap.data ?? const [];
                    if (snap.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (items.isEmpty) {
                      return Center(
                        child: Text(
                          t.nothingFound,
                          style: TextStyle(color: k.muted),
                        ),
                      );
                    }
                    return ListView.separated(
                      itemCount: items.length,
                      separatorBuilder: (_, _) =>
                          Divider(height: 1, color: k.line),
                      itemBuilder: (_, i) {
                        final f = items[i];
                        return ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 4,
                          ),
                          title: Text(
                            isRu ? f.nameRu : f.nameTk,
                            style: TextStyle(fontSize: 14, color: k.ink),
                          ),
                          subtitle: Text(
                            '${isRu ? f.portionRu : f.portionTk} · ${f.grams.round()} g',
                            style: TextStyle(fontSize: 12, color: k.muted),
                          ),
                          trailing: Text(
                            fmtInt(f.kcal),
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: k.ink,
                            ),
                          ),
                          onTap: () => Navigator.of(context).pop(f),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void showPortionSheet(
  BuildContext context,
  WidgetRef ref,
  FoodItem food,
  String meal,
) {
  final k = context.karakum;
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: k.canvas,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
    ),
    builder: (_) => _PortionSheet(food: food, meal: meal),
  );
}

class _PortionSheet extends ConsumerStatefulWidget {
  const _PortionSheet({required this.food, required this.meal});
  final FoodItem food;
  final String meal;

  @override
  ConsumerState<_PortionSheet> createState() => _PortionSheetState();
}

class _PortionSheetState extends ConsumerState<_PortionSheet> {
  double _qty = 1;
  bool _gramMode = false;
  late String _meal = widget.meal;
  final _gramCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _gramCtrl.text = widget.food.grams.round().toString();
  }

  @override
  void dispose() {
    _gramCtrl.dispose();
    super.dispose();
  }

  void _step(double d) => setState(() => _qty = (_qty + d).clamp(0.5, 99));

  void _onGram(String s) {
    final g = double.tryParse(s);
    if (g != null && widget.food.grams > 0) {
      setState(() => _qty = g / widget.food.grams);
    }
  }

  Future<void> _confirm() async {
    final f = widget.food;
    final t = L10n.of(context);
    final db = ref.read(databaseProvider);
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final id = _uuid.v4();
    await db.addDiaryEntry(
      FoodDiaryEntriesCompanion.insert(
        id: id,
        refType: 'seed',
        refId: f.id.toString(),
        consumedAt: DateTime.now(),
        localDate: localDateString(ref.read(foodDateProvider)),
        mealType: _meal,
        quantity: _qty,
        grams: f.grams * _qty,
        kcal: f.kcal * _qty,
        carbG: f.carbG * _qty,
        proteinG: f.proteinG * _qty,
        fatG: f.fatG * _qty,
        nameTkSnapshot: f.nameTk,
        nameRuSnapshot: f.nameRu,
        portionTkSnapshot: f.portionTk,
        portionRuSnapshot: f.portionRu,
      ),
    );
    if (!mounted) return;
    navigator.pop();
    messenger.showSnackBar(
      SnackBar(
        content: Text(t.savedMsg),
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: t.undoLabel,
          onPressed: () => db.deleteDiaryEntry(id),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = L10n.of(context);
    final k = context.karakum;
    final isRu = ref.watch(localeProvider).languageCode == 'ru';
    final f = widget.food;
    final grams = f.grams * _qty;
    final kcal = f.kcal * _qty;
    final qtyText = _qty == _qty.roundToDouble()
        ? _qty.round().toString()
        : fmtDec(_qty);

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
            _Grab(),
            Text(
              isRu ? f.nameRu : f.nameTk,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: k.ink,
              ),
            ),
            const SizedBox(height: 14),
            if (!_gramMode)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _StepButton(icon: Icons.remove, onTap: () => _step(-0.5)),
                  const SizedBox(width: 18),
                  Column(
                    children: [
                      Text(
                        qtyText,
                        style: KarakumTheme.serif(size: 23, color: k.ink),
                      ),
                      Text(
                        portionUnit(isRu ? f.portionRu : f.portionTk),
                        style: TextStyle(fontSize: 12, color: k.muted),
                      ),
                    ],
                  ),
                  const SizedBox(width: 18),
                  _StepButton(icon: Icons.add, onTap: () => _step(0.5)),
                ],
              )
            else
              Center(
                child: SizedBox(
                  width: 130,
                  child: TextField(
                    controller: _gramCtrl,
                    onChanged: _onGram,
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    style: KarakumTheme.serif(size: 22, color: k.ink),
                    decoration: InputDecoration(
                      suffixText: 'g',
                      filled: true,
                      fillColor: k.surface,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(13),
                        borderSide: BorderSide(color: k.line),
                      ),
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _Pill(
                  label: t.householdLabel,
                  selected: !_gramMode,
                  onTap: () => setState(() => _gramMode = false),
                ),
                const SizedBox(width: 9),
                _Pill(
                  label: t.gramLabel,
                  selected: _gramMode,
                  onTap: () => setState(() => _gramMode = true),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              '${grams.round()} g · ${fmtInt(kcal)} ${t.kcalShort}',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: k.muted),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                for (final m in mealTypes)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: _MealChip(
                        label: mealLabel(t, m),
                        selected: m == _meal,
                        onTap: () => setState(() => _meal = m),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: k.green,
                foregroundColor: k.onAccent,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: _confirm,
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

class _Grab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    return Container(
      width: 40,
      height: 4,
      margin: const EdgeInsets.only(top: 4, bottom: 14),
      decoration: BoxDecoration(
        color: k.line,
        borderRadius: BorderRadius.circular(9),
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: k.surface,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: k.line),
        ),
        child: Icon(icon, color: k.green),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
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
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? k.green : k.surface,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: selected ? k.green : k.line),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: selected ? k.onAccent : k.green,
          ),
        ),
      ),
    );
  }
}

class _MealChip extends StatelessWidget {
  const _MealChip({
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
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(13),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 9),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? k.green : k.surface,
          borderRadius: BorderRadius.circular(13),
          border: Border.all(color: selected ? k.green : k.line),
        ),
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            color: selected ? k.onAccent : k.muted,
          ),
        ),
      ),
    );
  }
}
