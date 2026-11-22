class FavoritePair {
  final String categoryId;
  final String fromUnitId;
  final String toUnitId;

  const FavoritePair({
    required this.categoryId,
    required this.fromUnitId,
    required this.toUnitId,
  });

  String get key => '$categoryId:$fromUnitId->$toUnitId';

  Map<String, dynamic> toJson() => {
        'categoryId': categoryId,
        'fromUnitId': fromUnitId,
        'toUnitId': toUnitId,
      };

  factory FavoritePair.fromJson(Map<String, dynamic> json) {
    return FavoritePair(
      categoryId: json['categoryId'] as String,
      fromUnitId: json['fromUnitId'] as String,
      toUnitId: json['toUnitId'] as String,
    );
  }
}
