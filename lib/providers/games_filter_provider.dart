import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:game_database_web/models/games_filter_settings.dart';

class GamesFilterNotifier extends StateNotifier<GamesFilterSettings> {
  GamesFilterNotifier() : super(GamesFilterSettings());

  void updateFilter(GamesFilterSettings newSettings) {
    state = newSettings;
  }

  void resetFilter() {
    state = GamesFilterSettings.empty;
  }
}

class GamesFilterTextNotifier extends StateNotifier<String> {
  GamesFilterTextNotifier() : super('');

  void setFilterText(String text) {
    state = text;
  }
}

final gamesFilterProvider =
    StateNotifierProvider<GamesFilterNotifier, GamesFilterSettings>((ref) {
  return GamesFilterNotifier();
});

final gamesFilterTextProvider =
    StateNotifierProvider<GamesFilterTextNotifier, String>((ref) {
  return GamesFilterTextNotifier();
});
