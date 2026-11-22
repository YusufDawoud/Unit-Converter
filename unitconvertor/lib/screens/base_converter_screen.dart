import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../services/conversion_engine.dart';

class BaseConverterScreen extends StatefulWidget {
  const BaseConverterScreen({super.key});

  @override
  State<BaseConverterScreen> createState() => _BaseConverterScreenState();
}

class _BaseConverterScreenState extends State<BaseConverterScreen> {
  final TextEditingController _textController =
      TextEditingController(text: '255');
  int _selectedSourceBase = 10;

  static const _numberBaseOptions = [
    (base: 2, label: 'BIN', title: 'Binary (Base 2)', hint: 'Digits 0-1'),
    (base: 8, label: 'OCT', title: 'Octal (Base 8)', hint: 'Digits 0-7'),
    (base: 10, label: 'DEC', title: 'Decimal (Base 10)', hint: 'Digits 0-9'),
    (
      base: 16,
      label: 'HEX',
      title: 'Hexadecimal (Base 16)',
      hint: '0-9 and A-F'
    ),
  ];

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final trimmedInput = _textController.text.trim();
    final results = ConversionEngine.convertNumberBase(
      trimmedInput,
      _selectedSourceBase,
    );
    final isValid = trimmedInput.isEmpty || results != null;

    final selectedBaseDetails = _numberBaseOptions.firstWhere(
      (baseOption) => baseOption.base == _selectedSourceBase,
    );

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Number Base Converter',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Convert integers across Binary, Octal, Decimal, and Hexadecimal.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 16),
        SegmentedButton<int>(
          segments: _numberBaseOptions
              .map(
                (baseOption) => ButtonSegment<int>(
                  value: baseOption.base,
                  label: Text(baseOption.label),
                ),
              )
              .toList(),
          selected: {_selectedSourceBase},
          onSelectionChanged: (selectedBaseValues) {
            final selectedSourceBase = selectedBaseValues.first;
            final convertedValue = results?[selectedSourceBase];
            setState(() {
              _selectedSourceBase = selectedSourceBase;
              if (convertedValue != null) {
                _textController.text = convertedValue;
                _textController.selection = TextSelection.fromPosition(
                  TextPosition(offset: _textController.text.length),
                );
              }
            });
          },
        ),
        const SizedBox(height: 14),
        TextField(
          controller: _textController,
          textCapitalization: TextCapitalization.characters,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w700,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
          decoration: InputDecoration(
            labelText: selectedBaseDetails.title,
            helperText: selectedBaseDetails.hint,
            errorText: isValid
                ? null
                : 'Invalid digit for ${selectedBaseDetails.label}',
            suffixIcon: trimmedInput.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear_rounded),
                    onPressed: () {
                      _textController.clear();
                      setState(() {});
                    },
                  )
                : null,
          ),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: 20),
        if (results != null)
          ..._numberBaseOptions.map((baseOption) {
            final convertedValue = results[baseOption.base] ?? '';
            final isSource = baseOption.base == _selectedSourceBase;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                elevation: 0,
                color: isSource
                    ? theme.colorScheme.primaryContainer.withValues(alpha: 0.55)
                    : theme.colorScheme.surfaceContainerLow,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color:
                        theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
                  ),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: theme.colorScheme.secondaryContainer,
                    child: Text(
                      baseOption.label,
                      style: theme.textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  title: Text(
                    baseOption.title,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  subtitle: SelectableText(
                    convertedValue,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  trailing: IconButton(
                    tooltip: 'Copy ${baseOption.label}',
                    icon: const Icon(Icons.copy_rounded, size: 18),
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: convertedValue));
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Copied ${baseOption.label}: $convertedValue',
                          ),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                    },
                  ),
                ),
              ),
            );
          }),
      ],
    );
  }
}
