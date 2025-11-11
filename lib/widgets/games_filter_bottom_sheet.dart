import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:game_database_web/providers/games_filter_provider.dart';
import 'package:game_database_web/widgets/range_slider_filter.dart';

class GamesFilterBottomSheet extends ConsumerWidget {
  const GamesFilterBottomSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filterSettings = ref.watch(gamesFilterProvider);
    final filterNotifier = ref.read(gamesFilterProvider.notifier);

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Filter',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    filterNotifier.resetFilter();
                  },
                  child: const Text('Zurücksetzen'),
                ),
              ],
            ),
            const SizedBox(height: 16),
            RangeSliderFilter(
              label: 'Action-Score',
              min: 0,
              max: 5,
              currentRange: filterSettings.actionRange,
              onChanged: (range) {
                filterNotifier.updateFilter(
                  filterSettings.copyWith(
                    actionRange: range,
                    clearActionRange: range == null,
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            RangeSliderFilter(
              label: 'Denk-Score',
              min: 0,
              max: 5,
              currentRange: filterSettings.thinkingRange,
              onChanged: (range) {
                filterNotifier.updateFilter(
                  filterSettings.copyWith(
                    thinkingRange: range,
                    clearThinkingRange: range == null,
                  ),
                );
              },
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Anwenden'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
