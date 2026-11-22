import 'package:flutter/material.dart';

class NumericKeypad extends StatelessWidget {
  final ValueChanged<String> onKeyTap;
  final VoidCallback onBackspace;
  final VoidCallback onClear;
  final VoidCallback onEqualsPressed;
  final bool allowNegative;

  const NumericKeypad({
    super.key,
    required this.onKeyTap,
    required this.onBackspace,
    required this.onClear,
    required this.onEqualsPressed,
    this.allowNegative = false,
  });

  @override
  Widget build(BuildContext context) {
    final rows = [
      ['7', '8', '9', 'C'],
      ['4', '5', '6', '⌫'],
      ['1', '2', '3', allowNegative ? '±' : '00'],
      ['0', '.', '000', '='],
    ];

    return Column(
      children: rows.map((row) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            children: row.map((label) {
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: _KeypadButton(
                    label: label,
                    onTap: () {
                      if (label == 'C') {
                        onClear();
                      } else if (label == '⌫') {
                        onBackspace();
                      } else if (label == '=') {
                        onEqualsPressed();
                      } else if (label == '00' || label == '000') {
                        for (final ch in label.split('')) {
                          onKeyTap(ch);
                        }
                      } else {
                        onKeyTap(label);
                      }
                    },
                  ),
                ),
              );
            }).toList(),
          ),
        );
      }).toList(),
    );
  }
}

class _KeypadButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _KeypadButton({
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isAction = label == 'C' || label == '⌫' || label == '±';
    final isSave = label == '=';

    final bgColor = isSave
        ? theme.colorScheme.primary
        : isAction
            ? theme.colorScheme.secondaryContainer
            : theme.colorScheme.surfaceContainerHigh;

    final fgColor = isSave
        ? theme.colorScheme.onPrimary
        : isAction
            ? theme.colorScheme.onSecondaryContainer
            : theme.colorScheme.onSurface;

    return Material(
      color: bgColor,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: SizedBox(
          height: 52,
          child: Center(
            child: label == '⌫'
                ? Icon(Icons.backspace_outlined, size: 20, color: fgColor)
                : label == '='
                    ? Icon(Icons.bookmark_add_outlined,
                        size: 22, color: fgColor)
                    : Text(
                        label,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: fgColor,
                        ),
                      ),
          ),
        ),
      ),
    );
  }
}
