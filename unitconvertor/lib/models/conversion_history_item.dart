class ConversionHistoryItem {
  final String id;
  final String categoryId;
  final String categoryName;
  final String fromUnitId;
  final String fromSymbol;
  final String toUnitId;
  final String toSymbol;
  final double inputValue;
  final double outputValue;
  final DateTime timestamp;

  const ConversionHistoryItem({
    required this.id,
    required this.categoryId,
    required this.categoryName,
    required this.fromUnitId,
    required this.fromSymbol,
    required this.toUnitId,
    required this.toSymbol,
    required this.inputValue,
    required this.outputValue,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'categoryId': categoryId,
        'categoryName': categoryName,
        'fromUnitId': fromUnitId,
        'fromSymbol': fromSymbol,
        'toUnitId': toUnitId,
        'toSymbol': toSymbol,
        'inputValue': inputValue,
        'outputValue': outputValue,
        'timestamp': timestamp.toIso8601String(),
      };

  factory ConversionHistoryItem.fromJson(Map<String, dynamic> json) {
    return ConversionHistoryItem(
      id: json['id'] as String,
      categoryId: json['categoryId'] as String,
      categoryName: json['categoryName'] as String,
      fromUnitId: json['fromUnitId'] as String,
      fromSymbol: json['fromSymbol'] as String,
      toUnitId: json['toUnitId'] as String,
      toSymbol: json['toSymbol'] as String,
      inputValue: (json['inputValue'] as num).toDouble(),
      outputValue: (json['outputValue'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }
}
