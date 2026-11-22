import '../models/conversion_category.dart';
import '../models/conversion_unit.dart';

class ConversionEngine {
  ConversionEngine._();

  static double convert({
    required ConversionCategory category,
    required ConversionUnit from,
    required ConversionUnit to,
    required double value,
  }) {
    if (from.id == to.id) return value;

    switch (category.kind) {
      case CategoryKind.standard:
        final baseValue = value * from.factorToBase;
        return baseValue / to.factorToBase;

      case CategoryKind.currency:
        final usdValue = value / from.factorToBase;
        return usdValue * to.factorToBase;

      case CategoryKind.temperature:
        return _convertTemperature(value, from.id, to.id);
    }
  }

  static double _convertTemperature(double value, String fromId, String toId) {
    // Convert input to Celsius first
    late double celsius;
    switch (fromId) {
      case 'c':
        celsius = value;
      case 'f':
        celsius = (value - 32.0) * 5.0 / 9.0;
      case 'k':
        celsius = value - 273.15;
      case 'r':
        celsius = (value - 491.67) * 5.0 / 9.0;
      default:
        celsius = value;
    }

    // Convert Celsius to target unit
    switch (toId) {
      case 'c':
        return celsius;
      case 'f':
        return celsius * 9.0 / 5.0 + 32.0;
      case 'k':
        return celsius + 273.15;
      case 'r':
        return (celsius + 273.15) * 9.0 / 5.0;
      default:
        return celsius;
    }
  }

  static String formatNumber(double value, {int maxDecimals = 6}) {
    if (value.isNaN || value.isInfinite) return '—';
    if (value == 0) return '0';

    final absoluteValue = value.abs();
    if (absoluteValue >= 1e12 || (absoluteValue > 0 && absoluteValue < 1e-6)) {
      return value.toStringAsExponential(4);
    }

    String fixed;
    if (absoluteValue >= 1000) {
      fixed = value.toStringAsFixed(2);
    } else if (absoluteValue >= 1) {
      fixed = value.toStringAsFixed(4);
    } else {
      fixed = value.toStringAsFixed(maxDecimals);
    }

    if (fixed.contains('.')) {
      fixed = fixed.replaceAll(RegExp(r'0+$'), '');
      fixed = fixed.replaceAll(RegExp(r'\.$'), '');
    }

    if (fixed == '-0') return '0';
    return fixed;
  }

  static Map<int, String>? convertNumberBase(String inputText, int fromBase) {
    final normalizedInput = inputText.trim().toUpperCase().replaceAll(' ', '');
    if (normalizedInput.isEmpty) return null;

    final parsedValue = BigInt.tryParse(normalizedInput, radix: fromBase);
    if (parsedValue == null) return null;

    return {
      2: parsedValue.toRadixString(2),
      8: parsedValue.toRadixString(8),
      10: parsedValue.toRadixString(10),
      16: parsedValue.toRadixString(16).toUpperCase(),
    };
  }
}
