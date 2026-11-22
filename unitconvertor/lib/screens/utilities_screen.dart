import 'package:flutter/material.dart';

class UtilitiesScreen extends StatefulWidget {
  const UtilitiesScreen({super.key});

  @override
  State<UtilitiesScreen> createState() => _UtilitiesScreenState();
}

class _UtilitiesScreenState extends State<UtilitiesScreen> {
  int _selectedUtilityIndex = 0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Utility Calculators',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 12),
        SegmentedButton<int>(
          segments: const [
            ButtonSegment(
                value: 0,
                label: Text('BMI'),
                icon: Icon(Icons.monitor_weight_outlined, size: 18)),
            ButtonSegment(
                value: 1,
                label: Text('Discount'),
                icon: Icon(Icons.local_offer_outlined, size: 18)),
          ],
          selected: {_selectedUtilityIndex},
          onSelectionChanged: (selectedUtilityIndexes) => setState(
            () => _selectedUtilityIndex = selectedUtilityIndexes.first,
          ),
        ),
        const SizedBox(height: 18),
        if (_selectedUtilityIndex == 0) const _BmiCalculatorCard(),
        if (_selectedUtilityIndex == 1) const _DiscountCalculatorCard(),
      ],
    );
  }
}

class _BmiCalculatorCard extends StatefulWidget {
  const _BmiCalculatorCard();

  @override
  State<_BmiCalculatorCard> createState() => _BmiCalculatorCardState();
}

class _BmiCalculatorCardState extends State<_BmiCalculatorCard> {
  bool _usesMetricUnits = true;
  final _weightController = TextEditingController(text: '70');
  final _heightController = TextEditingController(text: '175');

  @override
  void dispose() {
    _weightController.dispose();
    _heightController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final weight = double.tryParse(_weightController.text) ?? 0;
    final height = double.tryParse(_heightController.text) ?? 0;

    double bmi = 0;
    if (weight > 0 && height > 0) {
      if (_usesMetricUnits) {
        final meters = height / 100.0;
        bmi = weight / (meters * meters);
      } else {
        // Imperial: weight in lb, height in inches
        bmi = 703.0 * weight / (height * height);
      }
    }

    final (bmiCategoryLabel, bmiCategoryColor) = _getBmiCategory(bmi);
    final progress = (bmi / 40.0).clamp(0.0, 1.0);

    return Card(
      elevation: 0,
      color: theme.colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'BMI Calculator',
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const Spacer(),
                ChoiceChip(
                  label: Text(
                    _usesMetricUnits ? 'Metric (kg/cm)' : 'Imperial (lb/in)',
                  ),
                  selected: true,
                  onSelected: (_) {
                    setState(() {
                      _usesMetricUnits = !_usesMetricUnits;
                      _weightController.text = _usesMetricUnits ? '70' : '154';
                      _heightController.text = _usesMetricUnits ? '175' : '69';
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _weightController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText:
                          _usesMetricUnits ? 'Weight (kg)' : 'Weight (lb)',
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _heightController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: InputDecoration(
                      labelText:
                          _usesMetricUnits ? 'Height (cm)' : 'Height (in)',
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainer,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        bmi > 0 ? bmi.toStringAsFixed(1) : '—',
                        style: theme.textTheme.displaySmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: bmiCategoryColor,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: bmiCategoryColor.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          bmiCategoryLabel,
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: bmiCategoryColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 8,
                      color: bmiCategoryColor,
                      backgroundColor:
                          theme.colorScheme.surfaceContainerHighest,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  (String, Color) _getBmiCategory(double bmi) {
    if (bmi <= 0) return ('Enter values', Colors.grey);
    if (bmi < 18.5) return ('Underweight', const Color(0xFF3B82F6));
    if (bmi < 25.0) return ('Normal', const Color(0xFF10B981));
    if (bmi < 30.0) return ('Overweight', const Color(0xFFF59E0B));
    return ('Obese', const Color(0xFFEF4444));
  }
}

class _DiscountCalculatorCard extends StatefulWidget {
  const _DiscountCalculatorCard();

  @override
  State<_DiscountCalculatorCard> createState() =>
      _DiscountCalculatorCardState();
}

class _DiscountCalculatorCardState extends State<_DiscountCalculatorCard> {
  final _priceController = TextEditingController(text: '120');
  final _discountController = TextEditingController(text: '25');
  final _taxController = TextEditingController(text: '0');

  @override
  void dispose() {
    _priceController.dispose();
    _discountController.dispose();
    _taxController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final originalPrice = double.tryParse(_priceController.text) ?? 0;
    final discountPercent =
        (double.tryParse(_discountController.text) ?? 0).clamp(0, 100);
    final taxPercent =
        (double.tryParse(_taxController.text) ?? 0).clamp(0, 100);

    final savings = originalPrice * (discountPercent / 100.0);
    final afterDiscount = originalPrice - savings;
    final taxAmount = afterDiscount * (taxPercent / 100.0);
    final finalPrice = afterDiscount + taxAmount;

    return Card(
      elevation: 0,
      color: theme.colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
            color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Discount & Tax Calculator',
              style: theme.textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _priceController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: 'Original Price',
                prefixText: '\$ ',
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _discountController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Discount (%)',
                      suffixText: '%',
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _taxController,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(
                      labelText: 'Sales Tax (%)',
                      suffixText: '%',
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _SummaryRow(
                label: 'You Save', value: '\$${savings.toStringAsFixed(2)}'),
            _SummaryRow(
                label: 'After Discount',
                value: '\$${afterDiscount.toStringAsFixed(2)}'),
            _SummaryRow(
              label: 'Tax',
              value: '\$${taxAmount.toStringAsFixed(2)}',
            ),
            const Divider(),
            _SummaryRow(
              label: 'Final Price',
              value: '\$${finalPrice.toStringAsFixed(2)}',
              highlight: true,
            ),
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  final bool highlight;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(
            label,
            style: highlight
                ? theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700)
                : theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
          ),
          const Spacer(),
          Text(
            value,
            style: highlight
                ? theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: theme.colorScheme.primary,
                  )
                : theme.textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
