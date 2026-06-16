import 'package:flutter/services.dart';

class HapticService {
  static Future<void> tap() async {
    await HapticFeedback.lightImpact();
  }

  static Future<void> success() async {
    await HapticFeedback.heavyImpact();
  }
}