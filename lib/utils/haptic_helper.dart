import 'package:flutter/services.dart';
import 'package:vibration/vibration.dart';

class HapticHelper {
  static Future<void> light() async {
    try {
      await HapticFeedback.lightImpact();
    } catch (_) {}

    if (await Vibration.hasVibrator() ?? false) {
      Vibration.vibrate(duration: 70);
    }
  }

  static Future<void> medium() async {
    try {
      await HapticFeedback.mediumImpact();
    } catch (_) {}

    if (await Vibration.hasVibrator() ?? false) {
      Vibration.vibrate(duration: 125);
    }
  }

  static Future<void> heavy() async {
    try {
      await HapticFeedback.heavyImpact();
    } catch (_) {}

    if (await Vibration.hasVibrator() ?? false) {
      Vibration.vibrate(duration: 200);
    }
  }
}
