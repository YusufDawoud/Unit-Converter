import 'package:flutter/material.dart';
import 'conversion_unit.dart';

enum CategoryKind {
  standard,
  temperature,
  currency,
}

class ConversionCategory {
  final String id;
  final String name;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final CategoryKind kind;
  final String defaultFromId;
  final String defaultToId;
  final List<ConversionUnit> units;

  const ConversionCategory({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.kind,
    required this.defaultFromId,
    required this.defaultToId,
    required this.units,
  });

  ConversionUnit unitById(String id) {
    return units.firstWhere(
      (unit) => unit.id == id,
      orElse: () => units.first,
    );
  }
}
