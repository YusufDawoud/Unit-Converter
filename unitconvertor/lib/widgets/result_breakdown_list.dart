import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/conversion_category.dart';
import '../models/conversion_unit.dart';
import '../services/conversion_engine.dart';

class ResultBreakdownList extends StatelessWidget {
  final ConversionCategory category;
  final ConversionUnit fromUnit;
  final double inputValue;
  final ValueChanged<ConversionUnit> onSelectTarget;

  const ResultBreakdownList({
    super.key,
    required this.category,
    required this.fromUnit,
    required this.inputValue,
    required this.onSelectTarget,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final otherUnits =
        category.units.where((unit) => unit.id != fromUnit.id).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'All ${category.name} Equivalents',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 8),
        ...otherUnits.map((unit) {
          final convertedValue = ConversionEngine.convert(
            category: category,
            from: fromUnit,
            to: unit,
            value: inputValue,
          );
          final formattedValue = ConversionEngine.formatNumber(convertedValue);

          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Material(
              color: theme.colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(14),
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => onSelectTarget(unit),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              unit.name,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              unit.symbol,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        formattedValue,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton(
                        tooltip: 'Copy value',
                        visualDensity: VisualDensity.compact,
                        icon: const Icon(Icons.copy_rounded, size: 18),
                        onPressed: () {
                          Clipboard.setData(
                            ClipboardData(
                                text: '$formattedValue ${unit.symbol}'),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Copied $formattedValue ${unit.symbol}',
                              ),
                              duration: const Duration(seconds: 1),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
