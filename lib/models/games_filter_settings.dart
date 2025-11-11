import 'package:flutter/material.dart';

class GamesFilterSettings {
  final RangeValues? actionRange;
  final RangeValues? thinkingRange;

  GamesFilterSettings({
    this.actionRange,
    this.thinkingRange,
  });

  bool get isActive =>
      actionRange != null ||
      thinkingRange != null;

  GamesFilterSettings copyWith({
    RangeValues? actionRange,
    RangeValues? thinkingRange,
    bool clearActionRange = false,
    bool clearThinkingRange = false,
  }) {
    return GamesFilterSettings(
      actionRange: clearActionRange ? null : (actionRange ?? this.actionRange),
      thinkingRange: clearThinkingRange ? null : (thinkingRange ?? this.thinkingRange),
    );
  }

  static GamesFilterSettings get empty => GamesFilterSettings();
}
