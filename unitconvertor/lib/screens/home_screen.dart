import 'package:flutter/material.dart';
import '../data/converter_catalog.dart';
import '../state/converter_controller.dart';
import '../widgets/category_card.dart';
import 'base_converter_screen.dart';
import 'converter_screen.dart';
import 'history_favorites_screen.dart';
import 'utilities_screen.dart';

class HomeScreen extends StatefulWidget {
  final ConverterController controller;

  const HomeScreen({
    super.key,
    required this.controller,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTabIndex = 0;
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Multi Converter',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            tooltip: isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
            icon: Icon(
              isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
            ),
            onPressed: () => widget.controller.toggleTheme(
              MediaQuery.platformBrightnessOf(context),
            ),
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedTabIndex,
        children: [
          _buildCategoriesTab(context),
          const BaseConverterScreen(),
          const UtilitiesScreen(),
          HistoryFavoritesScreen(controller: widget.controller),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedTabIndex,
        onDestinationSelected: (selectedDestinationIndex) => setState(
          () => _selectedTabIndex = selectedDestinationIndex,
        ),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view_rounded),
            label: 'Convert',
          ),
          NavigationDestination(
            icon: Icon(Icons.code_outlined),
            selectedIcon: Icon(Icons.code_rounded),
            label: 'Bases',
          ),
          NavigationDestination(
            icon: Icon(Icons.calculate_outlined),
            selectedIcon: Icon(Icons.calculate_rounded),
            label: 'Utilities',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmarks_outlined),
            selectedIcon: Icon(Icons.bookmarks_rounded),
            label: 'Saved',
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesTab(BuildContext context) {
    final theme = Theme.of(context);
    final controller = widget.controller;

    final filteredCategories = ConverterCatalog.categories.where((category) {
      final normalizedSearchQuery = _searchQuery.trim().toLowerCase();
      if (normalizedSearchQuery.isEmpty) return true;
      return category.name.toLowerCase().contains(normalizedSearchQuery) ||
          category.subtitle.toLowerCase().contains(normalizedSearchQuery) ||
          category.units.any(
            (unit) =>
                unit.name.toLowerCase().contains(normalizedSearchQuery) ||
                unit.symbol.toLowerCase().contains(normalizedSearchQuery),
          );
    }).toList();

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
          children: [
            TextField(
              decoration: const InputDecoration(
                hintText: 'Search categories or units (e.g. km, USD, °C)...',
                prefixIcon: Icon(Icons.search_rounded),
              ),
              onChanged: (searchQuery) =>
                  setState(() => _searchQuery = searchQuery),
            ),
            if (controller.favorites.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(
                'Quick Favorites',
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.favorites.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final favorite = controller.favorites[index];
                    final category = ConverterCatalog.byId(favorite.categoryId);
                    final fromUnit = category.unitById(favorite.fromUnitId);
                    final toUnit = category.unitById(favorite.toUnitId);

                    return ActionChip(
                      avatar: Icon(
                        category.icon,
                        size: 16,
                        color: category.accentColor,
                      ),
                      label: Text('${fromUnit.symbol} → ${toUnit.symbol}'),
                      onPressed: () {
                        controller.openPair(
                          categoryId: favorite.categoryId,
                          fromUnitId: favorite.fromUnitId,
                          toUnitId: favorite.toUnitId,
                        );
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) =>
                                ConverterScreen(controller: controller),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
            const SizedBox(height: 16),
            Text(
              'Unit & Currency Converters',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 10),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.08,
              ),
              itemCount: filteredCategories.length,
              itemBuilder: (context, index) {
                final category = filteredCategories[index];
                return CategoryCard(
                  category: category,
                  onTap: () {
                    controller.selectCategory(category);
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ConverterScreen(controller: controller),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        );
      },
    );
  }
}
