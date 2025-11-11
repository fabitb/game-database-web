import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:game_database_web/models/game.dart';
import 'package:game_database_web/models/games_filter_settings.dart';
import 'package:game_database_web/providers/games_filter_provider.dart';
import 'package:game_database_web/services/backend_service.dart';

final backendServiceProvider = Provider<BackendService>((ref) {
  return BackendService();
});

class GamesNotifier extends StateNotifier<List<Game>> {
  final BackendService _backendService;
  bool _isLoading = false;
  String? _error;

  GamesNotifier(this._backendService) : super([]) {
    loadGames();
  }

  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadGames() async {
    _isLoading = true;
    _error = null;

    try {
      final games = await _backendService.getGames(showReviewedGames: true);
      state = games;
    } catch (e) {
      _error = e.toString();
      // Keep empty state on error
      state = [];
    } finally {
      _isLoading = false;
    }
  }

  Future<void> addGame(Game game) async {
    try {
      final newGame = await _backendService.createGame(game);
      state = [...state, newGame];
    } catch (e) {
      _error = e.toString();
      rethrow;
    }
  }

  Future<void> updateGame(Game updatedGame) async {
    try {
      final updated = await _backendService.updateGame(updatedGame);
      state = [
        for (final game in state)
          if (game.id == updated.id) updated else game,
      ];
    } catch (e) {
      _error = e.toString();
      rethrow;
    }
  }

  Future<void> deleteGame(String gameId) async {
    try {
      await _backendService.deleteGame(gameId);
      state = state.where((game) => game.id != gameId).toList();
    } catch (e) {
      _error = e.toString();
      rethrow;
    }
  }
}

final gamesProvider = StateNotifierProvider<GamesNotifier, List<Game>>((ref) {
  final backendService = ref.watch(backendServiceProvider);
  return GamesNotifier(backendService);
});

final filteredGamesProvider = Provider<List<Game>>((ref) {
  final games = ref.watch(gamesProvider);
  final searchText = ref.watch(gamesFilterTextProvider);
  final filterSettings = ref.watch(gamesFilterProvider);

  var filteredGames = games;

  // Filter by search text
  if (searchText.isNotEmpty) {
    filteredGames = filteredGames.where((game) {
      final titleMatch = game.title.toLowerCase().contains(searchText.toLowerCase());
      final categoryMatch = game.categories.any(
        (category) => category.toLowerCase().contains(searchText.toLowerCase()),
      );
      return titleMatch || categoryMatch;
    }).toList();
  }

  // Filter by action score range
  if (filterSettings.actionRange != null) {
    filteredGames = filteredGames.where((game) {
      return game.actionScore >= filterSettings.actionRange!.start &&
          game.actionScore <= filterSettings.actionRange!.end;
    }).toList();
  }

  // Filter by thinking score range
  if (filterSettings.thinkingRange != null) {
    filteredGames = filteredGames.where((game) {
      return game.cognitiveScore >= filterSettings.thinkingRange!.start &&
          game.cognitiveScore <= filterSettings.thinkingRange!.end;
    }).toList();
  }

  // Sort alphabetically by title
  filteredGames.sort((a, b) => a.title.compareTo(b.title));

  return filteredGames;
});
