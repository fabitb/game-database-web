import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:game_database_web/constants/kjg_colors.dart';
import 'package:game_database_web/models/game.dart';
import 'package:game_database_web/providers/games_provider.dart';

class EditGameScreen extends ConsumerStatefulWidget {
  final Game? game;

  const EditGameScreen({super.key, this.game});

  @override
  ConsumerState<EditGameScreen> createState() => _EditGameScreenState();
}

class _EditGameScreenState extends ConsumerState<EditGameScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _numberOfPlayersController;
  late TextEditingController _durationController;
  late TextEditingController _categoriesController;
  late TextEditingController _materialsController;
  late TextEditingController _ageLimitationsController;
  late TextEditingController _spaceLimitationsController;
  late TextEditingController _goalOfGameController;
  late TextEditingController _preparationsController;
  late TextEditingController _gameplayController;
  late TextEditingController _endingController;
  late TextEditingController _authorController;

  double _actionScore = 0;
  double _cognitiveScore = 0;

  @override
  void initState() {
    super.initState();
    final game = widget.game;
    _titleController = TextEditingController(text: game?.title ?? '');
    _numberOfPlayersController = TextEditingController(text: game?.numberOfPlayer ?? '');
    _durationController = TextEditingController(text: game?.duration ?? '');
    _categoriesController = TextEditingController(text: game?.categories.join(', ') ?? '');
    _materialsController = TextEditingController(text: game?.materials ?? '');
    _ageLimitationsController = TextEditingController(text: game?.ageLimitations ?? '');
    _spaceLimitationsController = TextEditingController(text: game?.spaceLimitations ?? '');
    _goalOfGameController = TextEditingController(text: game?.goalOfGame ?? '');
    _preparationsController = TextEditingController(text: game?.preparationsInstructions ?? '');
    _gameplayController = TextEditingController(text: game?.gameplayInstructions ?? '');
    _endingController = TextEditingController(text: game?.endingInstructions ?? '');
    _authorController = TextEditingController(text: game?.author ?? '');
    _actionScore = game?.actionScore.toDouble() ?? 0;
    _cognitiveScore = game?.cognitiveScore.toDouble() ?? 0;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _numberOfPlayersController.dispose();
    _durationController.dispose();
    _categoriesController.dispose();
    _materialsController.dispose();
    _ageLimitationsController.dispose();
    _spaceLimitationsController.dispose();
    _goalOfGameController.dispose();
    _preparationsController.dispose();
    _gameplayController.dispose();
    _endingController.dispose();
    _authorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.game != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Spiel bearbeiten' : 'Neues Spiel'),
        backgroundColor: KjGColors.kjgLightBlue,
        foregroundColor: KjGColors.kjgWhite,
        actions: [
          if (isEditing)
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () => _showDeleteDialog(context),
            ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Titel *',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Bitte einen Titel eingeben';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            _buildSlider('Action-Score', _actionScore, (value) {
              setState(() => _actionScore = value);
            }),
            const SizedBox(height: 16),
            _buildSlider('Denk-Score', _cognitiveScore, (value) {
              setState(() => _cognitiveScore = value);
            }),
            const SizedBox(height: 16),
            TextFormField(
              controller: _numberOfPlayersController,
              decoration: const InputDecoration(
                labelText: 'Anzahl Spieler *',
                hintText: 'z.B. 8-20',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Bitte Spieleranzahl eingeben';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _durationController,
              decoration: const InputDecoration(
                labelText: 'Dauer *',
                hintText: 'z.B. 15-30 Min',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Bitte Dauer eingeben';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _categoriesController,
              decoration: const InputDecoration(
                labelText: 'Kategorien *',
                hintText: 'Komma-getrennt, z.B. Fangspiel, Bewegung',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Bitte Kategorien eingeben';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _ageLimitationsController,
              decoration: const InputDecoration(
                labelText: 'Altersangabe',
                hintText: 'z.B. ab 8 Jahren',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _spaceLimitationsController,
              decoration: const InputDecoration(
                labelText: 'Platzbedarf *',
                hintText: 'z.B. Großer Raum oder draußen',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Bitte Platzbedarf eingeben';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _materialsController,
              decoration: const InputDecoration(
                labelText: 'Material *',
                border: OutlineInputBorder(),
              ),
              maxLines: 2,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Bitte Material eingeben';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _goalOfGameController,
              decoration: const InputDecoration(
                labelText: 'Ziel des Spiels *',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Bitte Spielziel eingeben';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _preparationsController,
              decoration: const InputDecoration(
                labelText: 'Vorbereitung *',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Bitte Vorbereitung eingeben';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _gameplayController,
              decoration: const InputDecoration(
                labelText: 'Spielablauf *',
                border: OutlineInputBorder(),
              ),
              maxLines: 5,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Bitte Spielablauf eingeben';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _endingController,
              decoration: const InputDecoration(
                labelText: 'Spielende *',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Bitte Spielende eingeben';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _authorController,
              decoration: const InputDecoration(
                labelText: 'Autor *',
                border: OutlineInputBorder(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Bitte Autor eingeben';
                }
                return null;
              },
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _saveGame,
              style: ElevatedButton.styleFrom(
                backgroundColor: KjGColors.kjgLightBlue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: Text(isEditing ? 'Speichern' : 'Spiel hinzufügen'),
            ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSlider(String label, double value, Function(double) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$label: ${value.round()}',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        Slider(
          value: value,
          min: 0,
          max: 5,
          divisions: 5,
          label: value.round().toString(),
          onChanged: onChanged,
          activeColor: KjGColors.kjgLightBlue,
        ),
      ],
    );
  }

  Future<void> _saveGame() async {
    if (_formKey.currentState!.validate()) {
      final categories = _categoriesController.text
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();

      final game = Game(
        id: widget.game?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        title: _titleController.text,
        actionScore: _actionScore.round(),
        cognitiveScore: _cognitiveScore.round(),
        numberOfPlayer: _numberOfPlayersController.text,
        duration: _durationController.text,
        ageLimitations: _ageLimitationsController.text.isEmpty
            ? null
            : _ageLimitationsController.text,
        spaceLimitations: _spaceLimitationsController.text,
        materials: _materialsController.text,
        goalOfGame: _goalOfGameController.text,
        preparationsInstructions: _preparationsController.text,
        gameplayInstructions: _gameplayController.text,
        endingInstructions: _endingController.text,
        categories: categories,
        author: _authorController.text,
        reviewed: widget.game?.reviewed ?? false,
      );

      try {
        if (widget.game == null) {
          await ref.read(gamesProvider.notifier).addGame(game);
        } else {
          await ref.read(gamesProvider.notifier).updateGame(game);
        }

        if (mounted) {
          Navigator.of(context).pop();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(widget.game == null
                  ? 'Spiel erfolgreich hinzugefügt'
                  : 'Spiel erfolgreich aktualisiert'),
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Fehler: $e'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Spiel löschen'),
        content: const Text('Möchten Sie dieses Spiel wirklich löschen?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Abbrechen'),
          ),
          TextButton(
            onPressed: () async {
              try {
                await ref.read(gamesProvider.notifier).deleteGame(widget.game!.id);
                if (mounted) {
                  Navigator.of(context).pop(); // Close dialog
                  Navigator.of(context).pop(); // Close edit screen
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Spiel gelöscht')),
                  );
                }
              } catch (e) {
                if (mounted) {
                  Navigator.of(context).pop(); // Close dialog
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Fehler beim Löschen: $e'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              }
            },
            child: const Text('Löschen', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
