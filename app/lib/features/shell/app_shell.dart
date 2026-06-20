import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/app_state.dart';
import '../../l10n/l10n.dart';
import '../../theme/karakum.dart';
import '../fasting/fasting_screen.dart';
import '../food/food_screen.dart';
import '../misc/profile_screen.dart';
import '../progress/progress_screen.dart';
import '../today/today_screen.dart';

class AppShell extends ConsumerWidget {
  const AppShell({super.key});

  static const _screens = [
    TodayScreen(),
    FoodScreen(),
    FastingScreen(),
    ProgressScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = L10n.of(context);
    final index = ref.watch(selectedTabProvider);
    final tabs = [
      (Icons.gps_fixed, t.tabToday),
      (Icons.restaurant, t.tabFood),
      (Icons.schedule, t.tabFasting),
      (Icons.bar_chart, t.tabProgress),
      (Icons.person_outline, t.tabProfile),
    ];

    return Scaffold(
      body: SafeArea(bottom: false, child: _screens[index]),
      bottomNavigationBar: _KarakumNavBar(
        index: index,
        tabs: tabs,
        onSelect: (i) => ref.read(selectedTabProvider.notifier).select(i),
      ),
    );
  }
}

class _KarakumNavBar extends StatelessWidget {
  const _KarakumNavBar({
    required this.index,
    required this.tabs,
    required this.onSelect,
  });

  final int index;
  final List<(IconData, String)> tabs;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    return Container(
      decoration: BoxDecoration(
        color: k.surface,
        border: Border(top: BorderSide(color: k.line)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(4, 9, 4, 8),
          child: Row(
            children: [
              for (var i = 0; i < tabs.length; i++)
                Expanded(
                  child: _NavItem(
                    icon: tabs[i].$1,
                    label: tabs[i].$2,
                    active: i == index,
                    onTap: () => onSelect(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final k = context.karakum;
    final color = active ? k.green : k.ink.withValues(alpha: 0.46);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 4,
              height: 4,
              margin: const EdgeInsets.only(bottom: 3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: active ? k.terracotta : Colors.transparent,
              ),
            ),
            Icon(icon, size: 23, color: color),
            const SizedBox(height: 3),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                letterSpacing: -0.1,
                fontWeight: active ? FontWeight.w600 : FontWeight.w400,
                color: active ? k.green : k.ink.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
