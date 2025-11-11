import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:game_database_web/constants/kjg_colors.dart';
import 'package:game_database_web/models/game.dart';
import 'package:game_database_web/providers/games_provider.dart';
import 'package:game_database_web/screens/edit_game_screen.dart';

class GameDetailScreen extends ConsumerWidget {
  final String gameId;

  const GameDetailScreen({super.key, required this.gameId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final games = ref.watch(gamesProvider);
    final game = games.firstWhere((g) => g.id == gameId);

    return Scaffold(
      appBar: AppBar(
        title: Text(game.title),
        backgroundColor: KjGColors.kjgLightBlue,
        foregroundColor: KjGColors.kjgWhite,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => EditGameScreen(game: game),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoCard(game),
                  const SizedBox(height: 16),
                  _buildSection('Ziel des Spiels', game.goalOfGame),
                  _buildSection('Vorbereitung', game.preparationsInstructions),
                  _buildSection('Spielablauf', game.gameplayInstructions),
                  _buildSection('Spielende', game.endingInstructions),
                  const SizedBox(height: 16),
                  _buildAuthor(game.author),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard(Game game) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _buildScoreBadge('Action', game.actionScore, KjGColors.kjgOrange),
                const SizedBox(width: 16),
                _buildScoreBadge('Denken', game.cognitiveScore, KjGColors.kjgPurple),
              ],
            ),
            const Divider(height: 24),
            _buildInfoRow(Icons.people_outline, 'Spieleranzahl', game.numberOfPlayer),
            const SizedBox(height: 8),
            _buildInfoRow(Icons.access_time, 'Dauer', game.duration),
            const SizedBox(height: 8),
            if (game.ageLimitations != null && game.ageLimitations!.isNotEmpty)
              _buildInfoRow(Icons.child_care, 'Alter', game.ageLimitations!),
            if (game.ageLimitations != null && game.ageLimitations!.isNotEmpty)
              const SizedBox(height: 8),
            _buildInfoRow(Icons.location_on_outlined, 'Platzbedarf', game.spaceLimitations),
            const SizedBox(height: 8),
            _buildInfoRow(Icons.inventory_2_outlined, 'Material', game.materials),
            const Divider(height: 24),
            _buildCategoriesChips(game.categories),
          ],
        ),
      ),
    );
  }

  Widget _buildScoreBadge(String label, int score, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              score.toString(),
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: KjGColors.kjgLightBlue),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCategoriesChips(List<String> categories) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: categories
          .map(
            (category) => Chip(
              label: Text(category),
              backgroundColor: KjGColors.kjgLightBlue.withOpacity(0.2),
            ),
          )
          .toList(),
    );
  }

  Widget _buildSection(String title, String content) {
    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: KjGColors.kjgLightBlue,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              content,
              style: const TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAuthor(String author) {
    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            const Icon(Icons.person_outline, color: KjGColors.kjgLightBlue),
            const SizedBox(width: 8),
            Text(
              'Autor: $author',
              style: const TextStyle(
                fontSize: 14,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
