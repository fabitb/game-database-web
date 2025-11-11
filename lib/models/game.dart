class Game {
  final String id;
  final String title;
  final int actionScore;
  final int cognitiveScore;
  final String numberOfPlayer;
  final String duration;
  final String? ageLimitations;
  final String spaceLimitations;
  final String materials;
  final String goalOfGame;
  final String preparationsInstructions;
  final String gameplayInstructions;
  final String endingInstructions;
  final List<String> categories;
  final String author;
  final bool reviewed;

  Game({
    required this.id,
    required this.title,
    required this.actionScore,
    required this.cognitiveScore,
    required this.numberOfPlayer,
    required this.duration,
    this.ageLimitations,
    required this.spaceLimitations,
    required this.materials,
    required this.goalOfGame,
    required this.preparationsInstructions,
    required this.gameplayInstructions,
    required this.endingInstructions,
    required this.categories,
    required this.author,
    this.reviewed = true,
  });

  factory Game.fromJson(Map<String, dynamic> json) {
    return Game(
      id: json['_id'] as String,
      title: json['title'] as String,
      actionScore: json['actionScore'] as int,
      cognitiveScore: json['cognitiveScore'] as int,
      numberOfPlayer: json['numberOfPlayer'] as String,
      duration: json['duration'] as String,
      ageLimitations: json['ageLimitations'] as String?,
      spaceLimitations: json['spaceLimitations'] as String,
      materials: json['materials'] as String,
      goalOfGame: json['goalOfGame'] as String,
      preparationsInstructions: json['preparationsInstructions'] as String,
      gameplayInstructions: json['gameplayInstructions'] as String,
      endingInstructions: json['endingInstructions'] as String,
      categories: List<String>.from(json['categories'] as List),
      author: json['author'] as String,
      reviewed: json['reviewed'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'title': title,
      'actionScore': actionScore,
      'cognitiveScore': cognitiveScore,
      'numberOfPlayer': numberOfPlayer,
      'duration': duration,
      'ageLimitations': ageLimitations,
      'spaceLimitations': spaceLimitations,
      'materials': materials,
      'goalOfGame': goalOfGame,
      'preparationsInstructions': preparationsInstructions,
      'gameplayInstructions': gameplayInstructions,
      'endingInstructions': endingInstructions,
      'categories': categories,
      'author': author,
      'reviewed': reviewed,
    };
  }

  Game copyWith({
    String? id,
    String? title,
    int? actionScore,
    int? cognitiveScore,
    String? numberOfPlayer,
    String? duration,
    String? ageLimitations,
    String? spaceLimitations,
    String? materials,
    String? goalOfGame,
    String? preparationsInstructions,
    String? gameplayInstructions,
    String? endingInstructions,
    List<String>? categories,
    String? author,
    bool? reviewed,
  }) {
    return Game(
      id: id ?? this.id,
      title: title ?? this.title,
      actionScore: actionScore ?? this.actionScore,
      cognitiveScore: cognitiveScore ?? this.cognitiveScore,
      numberOfPlayer: numberOfPlayer ?? this.numberOfPlayer,
      duration: duration ?? this.duration,
      ageLimitations: ageLimitations ?? this.ageLimitations,
      spaceLimitations: spaceLimitations ?? this.spaceLimitations,
      materials: materials ?? this.materials,
      goalOfGame: goalOfGame ?? this.goalOfGame,
      preparationsInstructions:
          preparationsInstructions ?? this.preparationsInstructions,
      gameplayInstructions: gameplayInstructions ?? this.gameplayInstructions,
      endingInstructions: endingInstructions ?? this.endingInstructions,
      categories: categories ?? this.categories,
      author: author ?? this.author,
      reviewed: reviewed ?? this.reviewed,
    );
  }
}
