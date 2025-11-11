import 'package:dio/dio.dart';
import 'package:game_database_web/models/game.dart';

const String backendBaseURL = String.fromEnvironment("API_URL");

class BackendService {
  final _dio = Dio(BaseOptions(baseUrl: backendBaseURL));

  BackendService();

  Future<List<Game>> getGames({bool showReviewedGames = true}) async {
    try {
      final response = await _dio.get("$backendBaseURL/games", queryParameters: {"reviewed": showReviewedGames});

      if (response.data case {"error": String error} when error.isNotEmpty) {
        throw Exception('API Error: $error');
      }

      if (response.data case List<dynamic> list) {
        return list.map((e) => Game.fromJson(e)).toList();
      }

      throw Exception('Unexpected response format');
    } catch (e) {
      throw Exception('Failed to load games: $e');
    }
  }

  Future<Game> createGame(Game game) async {
    try {
      final response = await _dio.post("$backendBaseURL/game", data: game.toJson());

      return Game.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to create game: $e');
    }
  }

  Future<Game> updateGame(Game game) async {
    try {
      final response = await _dio.put("$backendBaseURL/game/${game.id}", data: game.toJson());

      return Game.fromJson(response.data);
    } catch (e) {
      throw Exception('Failed to update game: $e');
    }
  }

  Future<void> deleteGame(String id) async {
    try {
      await _dio.delete("/game/$id");
    } catch (e) {
      throw Exception('Failed to delete game: $e');
    }
  }
}
