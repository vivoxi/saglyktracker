import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:health/health.dart';

/// Reads daily step totals from Health Connect (Android) / HealthKit (iOS).
///
/// Every path degrades to `null` so the dashboard can fall back gracefully:
/// unsupported platform, Health Connect unavailable, permission not granted,
/// or simply no data for the day. The passive read never shows a permission
/// prompt — only [connectAndRead], which is meant for an explicit user tap.
class HealthStepsService {
  HealthStepsService([Health? health]) : _health = health ?? Health();

  final Health _health;
  bool _configured = false;

  static const _types = [HealthDataType.STEPS];

  Future<void> _ensureConfigured() async {
    if (_configured) return;
    await _health.configure();
    _configured = true;
  }

  Future<bool> _available() async {
    if (Platform.isIOS) return true;
    if (!Platform.isAndroid) return false;
    return (await _health.getHealthConnectSdkStatus()) ==
        HealthConnectSdkStatus.sdkAvailable;
  }

  /// Today's steps if permission is already granted, else null. Never prompts.
  Future<int?> todaySteps() => _read(requestIfNeeded: false);

  /// Prompts for permission if needed, then reads. Call from an explicit user
  /// action, never during a widget build.
  Future<int?> connectAndRead() => _read(requestIfNeeded: true);

  Future<int?> _read({required bool requestIfNeeded}) async {
    try {
      await _ensureConfigured();
      if (!await _available()) return null;
      var granted = await _health.hasPermissions(_types) ?? false;
      if (!granted && requestIfNeeded) {
        granted = await _health.requestAuthorization(_types);
      }
      if (!granted) return null;
      final now = DateTime.now();
      final midnight = DateTime(now.year, now.month, now.day);
      return _health.getTotalStepsInInterval(midnight, now);
    } catch (_) {
      // Plugin/platform errors must not break the dashboard.
      return null;
    }
  }
}

final healthStepsServiceProvider =
    Provider<HealthStepsService>((ref) => HealthStepsService());

/// Today's step count from the platform health store, or null when
/// unavailable / denied / no-data. Passive — never triggers a permission
/// prompt (so opening the Today tab won't pop a dialog).
final todayStepsProvider = FutureProvider<int?>((ref) {
  return ref.watch(healthStepsServiceProvider).todaySteps();
});
