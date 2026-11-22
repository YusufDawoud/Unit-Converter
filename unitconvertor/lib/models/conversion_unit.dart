class ConversionUnit {
  final String id;
  final String name;
  final String symbol;
  final double factorToBase;

  const ConversionUnit({
    required this.id,
    required this.name,
    required this.symbol,
    this.factorToBase = 1.0,
  });
}
