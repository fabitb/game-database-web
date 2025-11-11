import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:game_database_web/constants/kjg_colors.dart';
import 'package:game_database_web/providers/games_filter_provider.dart';
import 'package:game_database_web/providers/games_provider.dart';
import 'package:game_database_web/screens/edit_game_screen.dart';
import 'package:game_database_web/screens/game_detail_screen.dart';
import 'package:game_database_web/widgets/game_item.dart';
import 'package:game_database_web/widgets/games_filter_bottom_sheet.dart';
import 'package:game_database_web/widgets/searchbar.dart';

class GameListScreen extends ConsumerWidget {
  const GameListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final games = ref.watch(filteredGamesProvider);
    final gamesFilter = ref.watch(gamesFilterProvider);
    final searchTextNotifier = ref.read(gamesFilterTextProvider.notifier);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: KjGColors.kjgLightBlue,
            foregroundColor: KjGColors.kjgWhite,
            pinned: true,
            floating: true,
            expandedHeight: 100.0,
            flexibleSpace: const FlexibleSpaceBar(
              centerTitle: true,
              title: Text(
                'Spiele-Datenbank',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 20.0, color: KjGColors.kjgWhite),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: Searchbar(onSearchString: searchTextNotifier.setFilterText),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final game = games[index];
              return Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: InkWell(
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => GameDetailScreen(gameId: game.id))),
                    child: GameItem(game: game),
                  ),
                ),
              );
            }, childCount: games.length),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 80)),
        ],
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'addGameButton',
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => const EditGameScreen())),
            backgroundColor: KjGColors.kjgLightBlue,
            child: const Icon(Icons.add, color: Colors.white),
          ),
          const SizedBox(height: 12),
          FloatingActionButton(
            heroTag: 'showFilterButton',
            onPressed: () => _showFilterSheet(context),
            backgroundColor: KjGColors.kjgLightBlue,
            child: Icon(gamesFilter.isActive ? Icons.filter_list : Icons.filter_list_off, color: Colors.white),
          ),
        ],
      ),
    );
  }

  void _showFilterSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return const GamesFilterBottomSheet();
      },
    );
  }
}
