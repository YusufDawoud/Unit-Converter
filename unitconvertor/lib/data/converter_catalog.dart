import 'package:flutter/material.dart';
import '../models/conversion_category.dart';
import '../models/conversion_unit.dart';

class ConverterCatalog {
  ConverterCatalog._();

  static const List<ConversionCategory> categories = [
    ConversionCategory(
      id: 'length',
      name: 'Length',
      subtitle: 'mm, cm, m, km, in, ft, mi',
      icon: Icons.straighten_rounded,
      accentColor: Color(0xFF3B82F6),
      kind: CategoryKind.standard,
      defaultFromId: 'km',
      defaultToId: 'mi',
      units: [
        ConversionUnit(
            id: 'mm', name: 'Millimeter', symbol: 'mm', factorToBase: 0.001),
        ConversionUnit(
            id: 'cm', name: 'Centimeter', symbol: 'cm', factorToBase: 0.01),
        ConversionUnit(id: 'm', name: 'Meter', symbol: 'm', factorToBase: 1.0),
        ConversionUnit(
            id: 'km', name: 'Kilometer', symbol: 'km', factorToBase: 1000.0),
        ConversionUnit(
            id: 'in', name: 'Inch', symbol: 'in', factorToBase: 0.0254),
        ConversionUnit(
            id: 'ft', name: 'Foot', symbol: 'ft', factorToBase: 0.3048),
        ConversionUnit(
            id: 'yd', name: 'Yard', symbol: 'yd', factorToBase: 0.9144),
        ConversionUnit(
            id: 'mi', name: 'Mile', symbol: 'mi', factorToBase: 1609.344),
        ConversionUnit(
            id: 'nmi',
            name: 'Nautical Mile',
            symbol: 'nmi',
            factorToBase: 1852.0),
      ],
    ),
    ConversionCategory(
      id: 'weight',
      name: 'Weight & Mass',
      subtitle: 'mg, g, kg, t, oz, lb, st',
      icon: Icons.scale_rounded,
      accentColor: Color(0xFF10B981),
      kind: CategoryKind.standard,
      defaultFromId: 'kg',
      defaultToId: 'lb',
      units: [
        ConversionUnit(
            id: 'mg', name: 'Milligram', symbol: 'mg', factorToBase: 0.000001),
        ConversionUnit(id: 'g', name: 'Gram', symbol: 'g', factorToBase: 0.001),
        ConversionUnit(
            id: 'kg', name: 'Kilogram', symbol: 'kg', factorToBase: 1.0),
        ConversionUnit(
            id: 't', name: 'Metric Ton', symbol: 't', factorToBase: 1000.0),
        ConversionUnit(
            id: 'oz',
            name: 'Ounce',
            symbol: 'oz',
            factorToBase: 0.028349523125),
        ConversionUnit(
            id: 'lb', name: 'Pound', symbol: 'lb', factorToBase: 0.45359237),
        ConversionUnit(
            id: 'st', name: 'Stone', symbol: 'st', factorToBase: 6.35029318),
      ],
    ),
    ConversionCategory(
      id: 'temperature',
      name: 'Temperature',
      subtitle: '°C, °F, K, °R',
      icon: Icons.thermostat_rounded,
      accentColor: Color(0xFFF97316),
      kind: CategoryKind.temperature,
      defaultFromId: 'c',
      defaultToId: 'f',
      units: [
        ConversionUnit(id: 'c', name: 'Celsius', symbol: '°C'),
        ConversionUnit(id: 'f', name: 'Fahrenheit', symbol: '°F'),
        ConversionUnit(id: 'k', name: 'Kelvin', symbol: 'K'),
        ConversionUnit(id: 'r', name: 'Rankine', symbol: '°R'),
      ],
    ),
    ConversionCategory(
      id: 'currency',
      name: 'Currency',
      subtitle: 'Offline reference rates (USD base)',
      icon: Icons.currency_exchange_rounded,
      accentColor: Color(0xFF8B5CF6),
      kind: CategoryKind.currency,
      defaultFromId: 'usd',
      defaultToId: 'eur',
      // For CategoryKind.currency, factorToBase stores units per 1 USD.
      units: [
        ConversionUnit(
            id: 'usd', name: 'US Dollar', symbol: 'USD', factorToBase: 1.0),
        ConversionUnit(
            id: 'eur', name: 'Euro', symbol: 'EUR', factorToBase: 0.92),
        ConversionUnit(
            id: 'gbp',
            name: 'British Pound',
            symbol: 'GBP',
            factorToBase: 0.79),
        ConversionUnit(
            id: 'jpy',
            name: 'Japanese Yen',
            symbol: 'JPY',
            factorToBase: 154.0),
        ConversionUnit(
            id: 'cad',
            name: 'Canadian Dollar',
            symbol: 'CAD',
            factorToBase: 1.39),
        ConversionUnit(
            id: 'aud',
            name: 'Australian Dollar',
            symbol: 'AUD',
            factorToBase: 1.52),
        ConversionUnit(
            id: 'chf', name: 'Swiss Franc', symbol: 'CHF', factorToBase: 0.88),
        ConversionUnit(
            id: 'cny', name: 'Chinese Yuan', symbol: 'CNY', factorToBase: 7.24),
        ConversionUnit(
            id: 'inr', name: 'Indian Rupee', symbol: 'INR', factorToBase: 84.4),
        ConversionUnit(
            id: 'aed', name: 'UAE Dirham', symbol: 'AED', factorToBase: 3.6725),
        ConversionUnit(
            id: 'sar', name: 'Saudi Riyal', symbol: 'SAR', factorToBase: 3.75),
        ConversionUnit(
            id: 'lbp',
            name: 'Lebanese Pound',
            symbol: 'LBP',
            factorToBase: 89500.0),
        ConversionUnit(
            id: 'try', name: 'Turkish Lira', symbol: 'TRY', factorToBase: 34.4),
        ConversionUnit(
            id: 'brl',
            name: 'Brazilian Real',
            symbol: 'BRL',
            factorToBase: 5.75),
        ConversionUnit(
            id: 'krw',
            name: 'South Korean Won',
            symbol: 'KRW',
            factorToBase: 1395.0),
      ],
    ),
    ConversionCategory(
      id: 'volume',
      name: 'Volume',
      subtitle: 'mL, L, m³, cup, pt, gal',
      icon: Icons.water_drop_rounded,
      accentColor: Color(0xFF06B6D4),
      kind: CategoryKind.standard,
      defaultFromId: 'l',
      defaultToId: 'gal',
      units: [
        ConversionUnit(
            id: 'ml', name: 'Milliliter', symbol: 'mL', factorToBase: 0.001),
        ConversionUnit(id: 'l', name: 'Liter', symbol: 'L', factorToBase: 1.0),
        ConversionUnit(
            id: 'm3', name: 'Cubic Meter', symbol: 'm³', factorToBase: 1000.0),
        ConversionUnit(
            id: 'tsp',
            name: 'US Teaspoon',
            symbol: 'tsp',
            factorToBase: 0.00492892159375),
        ConversionUnit(
            id: 'tbsp',
            name: 'US Tablespoon',
            symbol: 'tbsp',
            factorToBase: 0.01478676478125),
        ConversionUnit(
            id: 'floz',
            name: 'US Fluid Ounce',
            symbol: 'fl oz',
            factorToBase: 0.0295735295625),
        ConversionUnit(
            id: 'cup',
            name: 'US Cup',
            symbol: 'cup',
            factorToBase: 0.2365882365),
        ConversionUnit(
            id: 'pt', name: 'US Pint', symbol: 'pt', factorToBase: 0.473176473),
        ConversionUnit(
            id: 'gal',
            name: 'US Gallon',
            symbol: 'gal',
            factorToBase: 3.785411784),
      ],
    ),
    ConversionCategory(
      id: 'area',
      name: 'Area',
      subtitle: 'cm², m², ha, km², ft², ac',
      icon: Icons.square_foot_rounded,
      accentColor: Color(0xFFEC4899),
      kind: CategoryKind.standard,
      defaultFromId: 'm2',
      defaultToId: 'ft2',
      units: [
        ConversionUnit(
            id: 'mm2',
            name: 'Square Millimeter',
            symbol: 'mm²',
            factorToBase: 1e-6),
        ConversionUnit(
            id: 'cm2',
            name: 'Square Centimeter',
            symbol: 'cm²',
            factorToBase: 1e-4),
        ConversionUnit(
            id: 'm2', name: 'Square Meter', symbol: 'm²', factorToBase: 1.0),
        ConversionUnit(
            id: 'ha', name: 'Hectare', symbol: 'ha', factorToBase: 10000.0),
        ConversionUnit(
            id: 'km2',
            name: 'Square Kilometer',
            symbol: 'km²',
            factorToBase: 1e6),
        ConversionUnit(
            id: 'in2',
            name: 'Square Inch',
            symbol: 'in²',
            factorToBase: 0.00064516),
        ConversionUnit(
            id: 'ft2',
            name: 'Square Foot',
            symbol: 'ft²',
            factorToBase: 0.09290304),
        ConversionUnit(
            id: 'ac', name: 'Acre', symbol: 'ac', factorToBase: 4046.8564224),
        ConversionUnit(
            id: 'mi2',
            name: 'Square Mile',
            symbol: 'mi²',
            factorToBase: 2589988.110336),
      ],
    ),
    ConversionCategory(
      id: 'speed',
      name: 'Speed',
      subtitle: 'm/s, km/h, mph, kn, Mach',
      icon: Icons.speed_rounded,
      accentColor: Color(0xFFEF4444),
      kind: CategoryKind.standard,
      defaultFromId: 'kmh',
      defaultToId: 'mph',
      units: [
        ConversionUnit(
            id: 'ms',
            name: 'Meters / Second',
            symbol: 'm/s',
            factorToBase: 1.0),
        ConversionUnit(
            id: 'kmh',
            name: 'Kilometers / Hour',
            symbol: 'km/h',
            factorToBase: 1 / 3.6),
        ConversionUnit(
            id: 'mph',
            name: 'Miles / Hour',
            symbol: 'mph',
            factorToBase: 0.44704),
        ConversionUnit(
            id: 'kn',
            name: 'Knot',
            symbol: 'kn',
            factorToBase: 1852.0 / 3600.0),
        ConversionUnit(
            id: 'mach',
            name: 'Mach (Sea Level)',
            symbol: 'Ma',
            factorToBase: 343.0),
      ],
    ),
    ConversionCategory(
      id: 'time',
      name: 'Time',
      subtitle: 'ms, s, min, h, d, wk, yr',
      icon: Icons.schedule_rounded,
      accentColor: Color(0xFF14B8A6),
      kind: CategoryKind.standard,
      defaultFromId: 'h',
      defaultToId: 'min',
      units: [
        ConversionUnit(
            id: 'ms', name: 'Millisecond', symbol: 'ms', factorToBase: 0.001),
        ConversionUnit(id: 's', name: 'Second', symbol: 's', factorToBase: 1.0),
        ConversionUnit(
            id: 'min', name: 'Minute', symbol: 'min', factorToBase: 60.0),
        ConversionUnit(
            id: 'h', name: 'Hour', symbol: 'h', factorToBase: 3600.0),
        ConversionUnit(
            id: 'd', name: 'Day', symbol: 'd', factorToBase: 86400.0),
        ConversionUnit(
            id: 'wk', name: 'Week', symbol: 'wk', factorToBase: 604800.0),
        ConversionUnit(
            id: 'mo',
            name: 'Month (Avg)',
            symbol: 'mo',
            factorToBase: 2629800.0),
        ConversionUnit(
            id: 'yr',
            name: 'Year (Julian)',
            symbol: 'yr',
            factorToBase: 31557600.0),
      ],
    ),
    ConversionCategory(
      id: 'data',
      name: 'Data Storage',
      subtitle: 'Bit, B, KB, MB, GB, TB (1024)',
      icon: Icons.storage_rounded,
      accentColor: Color(0xFF6366F1),
      kind: CategoryKind.standard,
      defaultFromId: 'gb',
      defaultToId: 'mb',
      units: [
        ConversionUnit(
            id: 'bit', name: 'Bit', symbol: 'b', factorToBase: 0.125),
        ConversionUnit(
            id: 'byte', name: 'Byte', symbol: 'B', factorToBase: 1.0),
        ConversionUnit(
            id: 'kb',
            name: 'Kilobyte (1024 B)',
            symbol: 'KB',
            factorToBase: 1024.0),
        ConversionUnit(
            id: 'mb', name: 'Megabyte', symbol: 'MB', factorToBase: 1048576.0),
        ConversionUnit(
            id: 'gb',
            name: 'Gigabyte',
            symbol: 'GB',
            factorToBase: 1073741824.0),
        ConversionUnit(
            id: 'tb',
            name: 'Terabyte',
            symbol: 'TB',
            factorToBase: 1099511627776.0),
      ],
    ),
  ];

  static ConversionCategory byId(String id) {
    return categories.firstWhere(
      (category) => category.id == id,
      orElse: () => categories.first,
    );
  }
}
