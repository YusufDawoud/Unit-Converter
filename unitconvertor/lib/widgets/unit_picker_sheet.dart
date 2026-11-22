import 'package:flutter/material.dart';
import '../models/conversion_unit.dart';

class UnitPickerSheet extends StatefulWidget {
  final String title;
  final List<ConversionUnit> units;
  final String selectedUnitId;

  const UnitPickerSheet({
    super.key,
    required this.title,
    required this.units,
    required this.selectedUnitId,
  });

  static Future<ConversionUnit?> show(
    BuildContext context, {
    required String title,
    required List<ConversionUnit> units,
    required String selectedUnitId,
  }) {
    return showModalBottomSheet<ConversionUnit>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => UnitPickerSheet(
        title: title,
        units: units,
        selectedUnitId: selectedUnitId,
      ),
    );
  }

  @override
  State<UnitPickerSheet> createState() => _UnitPickerSheetState();
}

class _UnitPickerSheetState extends State<UnitPickerSheet> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filteredUnits = widget.units.where((unit) {
      final normalizedQuery = _query.trim().toLowerCase();
      if (normalizedQuery.isEmpty) return true;
      return unit.name.toLowerCase().contains(normalizedQuery) ||
          unit.symbol.toLowerCase().contains(normalizedQuery);
    }).toList();

    return DraggableScrollableSheet(
      initialChildSize: 0.65,
      minChildSize: 0.45,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.title,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                autofocus: false,
                decoration: const InputDecoration(
                  hintText: 'Search unit name or symbol...',
                  prefixIcon: Icon(Icons.search_rounded),
                ),
                onChanged: (searchQuery) =>
                    setState(() => _query = searchQuery),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.separated(
                  controller: scrollController,
                  itemCount: filteredUnits.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 6),
                  itemBuilder: (context, index) {
                    final unit = filteredUnits[index];
                    final selected = unit.id == widget.selectedUnitId;
                    return ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      tileColor: selected
                          ? theme.colorScheme.primaryContainer
                          : theme.colorScheme.surfaceContainerLow,
                      leading: CircleAvatar(
                        backgroundColor: selected
                            ? theme.colorScheme.primary
                            : theme.colorScheme.surfaceContainerHighest,
                        foregroundColor: selected
                            ? theme.colorScheme.onPrimary
                            : theme.colorScheme.onSurface,
                        child: Text(
                          unit.symbol.length > 4
                              ? unit.symbol.substring(0, 4)
                              : unit.symbol,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      title: Text(
                        unit.name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(unit.symbol),
                      trailing: selected
                          ? Icon(
                              Icons.check_circle_rounded,
                              color: theme.colorScheme.primary,
                            )
                          : null,
                      onTap: () => Navigator.of(context).pop(unit),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
