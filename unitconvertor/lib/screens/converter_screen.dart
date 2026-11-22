import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/conversion_category.dart';
import '../state/converter_controller.dart';
import '../widgets/numeric_keypad.dart';
import '../widgets/result_breakdown_list.dart';
import '../widgets/unit_picker_sheet.dart';

class ConverterScreen extends StatefulWidget {
  final ConverterController controller;

  const ConverterScreen({
    super.key,
    required this.controller,
  });

  @override
  State<ConverterScreen> createState() => _ConverterScreenState();
}

class _ConverterScreenState extends State<ConverterScreen> {
  bool _showAllUnits = false;
  double _swapTurns = 0.0;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final controller = widget.controller;
        final category = controller.selectedCategory;
        final theme = Theme.of(context);
        final isTemperature = category.kind == CategoryKind.temperature;
        final isCurrency = category.kind == CategoryKind.currency;

        return Scaffold(
          appBar: AppBar(
            title: Row(
              children: [
                Icon(category.icon, color: category.accentColor, size: 22),
                const SizedBox(width: 8),
                Text(
                  category.name,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ],
            ),
            actions: [
              IconButton(
                tooltip: controller.isCurrentFavorite
                    ? 'Remove favorite pair'
                    : 'Save pair to favorites',
                icon: Icon(
                  controller.isCurrentFavorite
                      ? Icons.star_rounded
                      : Icons.star_outline_rounded,
                  color: controller.isCurrentFavorite ? Colors.amber : null,
                ),
                onPressed: () async {
                  final wasFavorite = controller.isCurrentFavorite;
                  await controller.toggleFavorite();
                  if (!context.mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        wasFavorite
                            ? 'Removed from favorites'
                            : 'Added to favorites',
                      ),
                      duration: const Duration(seconds: 1),
                    ),
                  );
                },
              ),
              IconButton(
                tooltip: 'Save conversion to history',
                icon: const Icon(Icons.bookmark_add_outlined),
                onPressed: () => _saveToHistory(context, controller),
              ),
            ],
          ),
          body: SafeArea(
            child: Column(
              children: [
                if (isCurrency)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.secondaryContainer
                            .withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.offline_bolt_rounded,
                            size: 16,
                            color: theme.colorScheme.onSecondaryContainer,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Offline reference rates (no internet required)',
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: theme.colorScheme.onSecondaryContainer,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Column(
                        children: [
                          _UnitValueCard(
                            label: 'From',
                            unitName: controller.fromUnit.name,
                            unitSymbol: controller.fromUnit.symbol,
                            valueText: controller.inputText,
                            accentColor: category.accentColor,
                            isInput: true,
                            onUnitTap: () async {
                              final selectedUnit = await UnitPickerSheet.show(
                                context,
                                title: 'Select Source Unit',
                                units: category.units,
                                selectedUnitId: controller.fromUnit.id,
                              );
                              if (selectedUnit != null) {
                                controller.setFromUnit(selectedUnit);
                              }
                            },
                            onCopyTap: () => _copyValue(
                              context,
                              '${controller.inputText} '
                              '${controller.fromUnit.symbol}',
                            ),
                          ),
                          const SizedBox(height: 10),
                          _UnitValueCard(
                            label: 'To',
                            unitName: controller.toUnit.name,
                            unitSymbol: controller.toUnit.symbol,
                            valueText: controller.formattedOutput,
                            accentColor: category.accentColor,
                            isInput: false,
                            onUnitTap: () async {
                              final selectedUnit = await UnitPickerSheet.show(
                                context,
                                title: 'Select Target Unit',
                                units: category.units,
                                selectedUnitId: controller.toUnit.id,
                              );
                              if (selectedUnit != null) {
                                controller.setToUnit(selectedUnit);
                              }
                            },
                            onCopyTap: () => _copyValue(
                              context,
                              '${controller.formattedOutput} '
                              '${controller.toUnit.symbol}',
                            ),
                          ),
                        ],
                      ),
                      Material(
                        color: theme.colorScheme.primaryContainer,
                        elevation: 2,
                        shape: const CircleBorder(),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () {
                            setState(() => _swapTurns += 0.5);
                            controller.swapUnits();
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: AnimatedRotation(
                              turns: _swapTurns,
                              duration: const Duration(milliseconds: 220),
                              child: Icon(
                                Icons.swap_vert_rounded,
                                color: theme.colorScheme.onPrimaryContainer,
                                size: 24,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment<bool>(
                        value: false,
                        icon: Icon(Icons.dialpad_rounded, size: 18),
                        label: Text('Keypad'),
                      ),
                      ButtonSegment<bool>(
                        value: true,
                        icon: Icon(Icons.list_alt_rounded, size: 18),
                        label: Text('All Units'),
                      ),
                    ],
                    selected: {_showAllUnits},
                    onSelectionChanged: (selectedViews) {
                      setState(() => _showAllUnits = selectedViews.first);
                    },
                  ),
                ),
                const SizedBox(height: 6),
                Expanded(
                  child: _showAllUnits
                      ? SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                          child: ResultBreakdownList(
                            category: category,
                            fromUnit: controller.fromUnit,
                            inputValue: controller.parsedInput,
                            onSelectTarget: (unit) {
                              controller.setToUnit(unit);
                              setState(() => _showAllUnits = false);
                            },
                          ),
                        )
                      : Padding(
                          padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              NumericKeypad(
                                allowNegative: isTemperature,
                                onKeyTap: (key) {
                                  controller.appendDigit(key);
                                },
                                onBackspace: controller.backspace,
                                onClear: controller.clearInput,
                                onEqualsPressed: () =>
                                    _saveToHistory(context, controller),
                              ),
                            ],
                          ),
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _saveToHistory(
    BuildContext context,
    ConverterController controller,
  ) async {
    await controller.saveCurrentToHistory();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Saved ${controller.inputText} ${controller.fromUnit.symbol} = '
          '${controller.formattedOutput} ${controller.toUnit.symbol}',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _copyValue(BuildContext context, String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Copied $text'),
        duration: const Duration(seconds: 1),
      ),
    );
  }
}

class _UnitValueCard extends StatelessWidget {
  final String label;
  final String unitName;
  final String unitSymbol;
  final String valueText;
  final Color accentColor;
  final bool isInput;
  final VoidCallback onUnitTap;
  final VoidCallback onCopyTap;

  const _UnitValueCard({
    required this.label,
    required this.unitName,
    required this.unitSymbol,
    required this.valueText,
    required this.accentColor,
    required this.isInput,
    required this.onUnitTap,
    required this.onCopyTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 12, 14),
      decoration: BoxDecoration(
        color: isInput
            ? theme.colorScheme.surfaceContainerLow
            : theme.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isInput
              ? accentColor.withValues(alpha: 0.5)
              : theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
          width: isInput ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                label.toUpperCase(),
                style: theme.textTheme.labelSmall?.copyWith(
                  letterSpacing: 0.8,
                  fontWeight: FontWeight.w700,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const Spacer(),
              InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: onUnitTap,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '$unitName ($unitSymbol)',
                        style: theme.textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(Icons.keyboard_arrow_down_rounded, size: 18),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: FittedBox(
                  alignment: Alignment.centerLeft,
                  fit: BoxFit.scaleDown,
                  child: Text(
                    valueText,
                    maxLines: 1,
                    style: theme.textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                unitSymbol,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: accentColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
              IconButton(
                tooltip: 'Copy',
                icon: const Icon(Icons.copy_rounded, size: 18),
                onPressed: onCopyTap,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
