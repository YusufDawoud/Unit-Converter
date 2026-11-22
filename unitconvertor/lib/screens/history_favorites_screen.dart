import 'package:flutter/material.dart';
import '../data/converter_catalog.dart';
import '../services/conversion_engine.dart';
import '../state/converter_controller.dart';
import 'converter_screen.dart';

class HistoryFavoritesScreen extends StatefulWidget {
  final ConverterController controller;

  const HistoryFavoritesScreen({
    super.key,
    required this.controller,
  });

  @override
  State<HistoryFavoritesScreen> createState() => _HistoryFavoritesScreenState();
}

class _HistoryFavoritesScreenState extends State<HistoryFavoritesScreen> {
  bool _showConversionHistory = false;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final controller = widget.controller;
        final theme = Theme.of(context);

        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Saved & History',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Spacer(),
                  if (_showConversionHistory && controller.history.isNotEmpty)
                    TextButton.icon(
                      onPressed: controller.clearHistory,
                      icon: const Icon(Icons.delete_sweep_outlined, size: 18),
                      label: const Text('Clear'),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              SegmentedButton<bool>(
                segments: [
                  ButtonSegment(
                    value: false,
                    icon: const Icon(Icons.star_rounded, size: 18),
                    label: Text('Favorites (${controller.favorites.length})'),
                  ),
                  ButtonSegment(
                    value: true,
                    icon: const Icon(Icons.history_rounded, size: 18),
                    label: Text('History (${controller.history.length})'),
                  ),
                ],
                selected: {_showConversionHistory},
                onSelectionChanged: (selectedHistoryTabs) => setState(
                  () => _showConversionHistory = selectedHistoryTabs.first,
                ),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: _showConversionHistory
                    ? _buildHistoryList(context, controller)
                    : _buildFavoritesList(context, controller),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFavoritesList(
    BuildContext context,
    ConverterController controller,
  ) {
    final theme = Theme.of(context);
    if (controller.favorites.isEmpty) {
      return Center(
        child: Text(
          'No favorite unit pairs yet.\nTap the star icon in any converter to pin it here.',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      );
    }

    return ListView.separated(
      itemCount: controller.favorites.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final favorite = controller.favorites[index];
        final category = ConverterCatalog.byId(favorite.categoryId);
        final fromUnit = category.unitById(favorite.fromUnitId);
        final toUnit = category.unitById(favorite.toUnitId);

        return Card(
          elevation: 0,
          color: theme.colorScheme.surfaceContainerLow,
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: category.accentColor.withValues(alpha: 0.16),
              child: Icon(category.icon, color: category.accentColor, size: 20),
            ),
            title: Text(
              '${fromUnit.name} → ${toUnit.name}',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: Text(
                '${category.name} (${fromUnit.symbol} → ${toUnit.symbol})'),
            trailing: IconButton(
              icon: const Icon(Icons.star_rounded, color: Colors.amber),
              onPressed: () => controller.removeFavorite(favorite),
            ),
            onTap: () {
              controller.openPair(
                categoryId: favorite.categoryId,
                fromUnitId: favorite.fromUnitId,
                toUnitId: favorite.toUnitId,
              );
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ConverterScreen(controller: controller),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildHistoryList(
    BuildContext context,
    ConverterController controller,
  ) {
    final theme = Theme.of(context);
    if (controller.history.isEmpty) {
      return Center(
        child: Text(
          'No saved conversions yet.\nTap the bookmark icon or "=" in a converter to save.',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      );
    }

    return ListView.separated(
      itemCount: controller.history.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final historyItem = controller.history[index];
        final category = ConverterCatalog.byId(historyItem.categoryId);
        final formattedInputValue =
            ConversionEngine.formatNumber(historyItem.inputValue);
        final formattedOutputValue =
            ConversionEngine.formatNumber(historyItem.outputValue);

        return Card(
          elevation: 0,
          color: theme.colorScheme.surfaceContainerLow,
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: category.accentColor.withValues(alpha: 0.16),
              child: Icon(category.icon, color: category.accentColor, size: 20),
            ),
            title: Text(
              '$formattedInputValue ${historyItem.fromSymbol} = '
              '$formattedOutputValue ${historyItem.toSymbol}',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: Text(historyItem.categoryName),
            trailing: IconButton(
              icon: const Icon(Icons.close_rounded, size: 18),
              onPressed: () => controller.deleteHistoryItem(historyItem.id),
            ),
            onTap: () {
              controller.openPair(
                categoryId: historyItem.categoryId,
                fromUnitId: historyItem.fromUnitId,
                toUnitId: historyItem.toUnitId,
                initialValue: formattedInputValue,
              );
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ConverterScreen(controller: controller),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
