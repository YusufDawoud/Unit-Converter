import 'package:flutter/material.dart';
import '../data/converter_catalog.dart';
import '../models/conversion_category.dart';
import '../models/conversion_history_item.dart';
import '../models/conversion_unit.dart';
import '../models/favorite_pair.dart';
import '../services/conversion_engine.dart';
import '../services/storage_service.dart';

class ConverterController extends ChangeNotifier {
  final StorageService _storage;

  ConverterController({StorageService? storage})
      : _storage = storage ?? StorageService() {
    _selectedCategory = ConverterCatalog.categories.first;
    _fromUnit = _selectedCategory.unitById(_selectedCategory.defaultFromId);
    _toUnit = _selectedCategory.unitById(_selectedCategory.defaultToId);
  }

  late ConversionCategory _selectedCategory;
  late ConversionUnit _fromUnit;
  late ConversionUnit _toUnit;
  String _inputText = '1';
  ThemeMode _themeMode = ThemeMode.system;

  List<FavoritePair> _favorites = [];
  List<ConversionHistoryItem> _history = [];

  ConversionCategory get selectedCategory => _selectedCategory;
  ConversionUnit get fromUnit => _fromUnit;
  ConversionUnit get toUnit => _toUnit;
  String get inputText => _inputText;
  ThemeMode get themeMode => _themeMode;
  List<FavoritePair> get favorites => List.unmodifiable(_favorites);
  List<ConversionHistoryItem> get history => List.unmodifiable(_history);

  double get parsedInput => double.tryParse(_inputText) ?? 0.0;

  double get convertedValue => ConversionEngine.convert(
        category: _selectedCategory,
        from: _fromUnit,
        to: _toUnit,
        value: parsedInput,
      );

  String get formattedOutput => ConversionEngine.formatNumber(convertedValue);

  bool get isCurrentFavorite {
    final key = '${_selectedCategory.id}:${_fromUnit.id}->${_toUnit.id}';
    return _favorites.any((favorite) => favorite.key == key);
  }

  Future<void> init() async {
    _favorites = await _storage.loadFavorites();
    _history = await _storage.loadHistory();
    final savedDark = await _storage.loadDarkMode();
    if (savedDark != null) {
      _themeMode = savedDark ? ThemeMode.dark : ThemeMode.light;
    }
    notifyListeners();
  }

  Future<void> toggleTheme(Brightness currentPlatformBrightness) async {
    final currentlyDark = _themeMode == ThemeMode.dark ||
        (_themeMode == ThemeMode.system &&
            currentPlatformBrightness == Brightness.dark);
    _themeMode = currentlyDark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
    await _storage.saveDarkMode(_themeMode == ThemeMode.dark);
  }

  void selectCategory(ConversionCategory category) {
    if (_selectedCategory.id == category.id) return;
    _selectedCategory = category;
    _fromUnit = category.unitById(category.defaultFromId);
    _toUnit = category.unitById(category.defaultToId);
    _inputText = '1';
    notifyListeners();
  }

  void openPair({
    required String categoryId,
    required String fromUnitId,
    required String toUnitId,
    String? initialValue,
  }) {
    final category = ConverterCatalog.byId(categoryId);
    _selectedCategory = category;
    _fromUnit = category.unitById(fromUnitId);
    _toUnit = category.unitById(toUnitId);
    _inputText =
        initialValue != null && initialValue.isNotEmpty ? initialValue : '1';
    notifyListeners();
  }

  void setFromUnit(ConversionUnit unit) {
    _fromUnit = unit;
    notifyListeners();
  }

  void setToUnit(ConversionUnit unit) {
    _toUnit = unit;
    notifyListeners();
  }

  void swapUnits() {
    final previousFromUnit = _fromUnit;
    _fromUnit = _toUnit;
    _toUnit = previousFromUnit;
    notifyListeners();
  }

  void setInputText(String value) {
    _inputText = value;
    notifyListeners();
  }

  void appendDigit(String char) {
    if (char == '.') {
      if (_inputText.contains('.')) return;
      _inputText = _inputText.isEmpty ? '0.' : '$_inputText.';
    } else if (char == '±') {
      if (_inputText.startsWith('-')) {
        _inputText = _inputText.substring(1);
      } else if (_inputText.isNotEmpty && _inputText != '0') {
        _inputText = '-$_inputText';
      }
    } else {
      if (_inputText == '0') {
        _inputText = char;
      } else {
        if (_inputText.length >= 15) return;
        _inputText = '$_inputText$char';
      }
    }
    notifyListeners();
  }

  void backspace() {
    if (_inputText.isEmpty) return;
    _inputText = _inputText.substring(0, _inputText.length - 1);
    if (_inputText == '-' || _inputText.isEmpty) {
      _inputText = '0';
    }
    notifyListeners();
  }

  void clearInput() {
    _inputText = '0';
    notifyListeners();
  }

  Future<void> toggleFavorite() async {
    final pair = FavoritePair(
      categoryId: _selectedCategory.id,
      fromUnitId: _fromUnit.id,
      toUnitId: _toUnit.id,
    );
    final favoriteIndex =
        _favorites.indexWhere((favorite) => favorite.key == pair.key);
    if (favoriteIndex >= 0) {
      _favorites.removeAt(favoriteIndex);
    } else {
      _favorites.insert(0, pair);
    }
    notifyListeners();
    await _storage.saveFavorites(_favorites);
  }

  Future<void> removeFavorite(FavoritePair pair) async {
    _favorites.removeWhere((favorite) => favorite.key == pair.key);
    notifyListeners();
    await _storage.saveFavorites(_favorites);
  }

  Future<void> saveCurrentToHistory() async {
    final value = double.tryParse(_inputText);
    if (value == null) return;

    final item = ConversionHistoryItem(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      categoryId: _selectedCategory.id,
      categoryName: _selectedCategory.name,
      fromUnitId: _fromUnit.id,
      fromSymbol: _fromUnit.symbol,
      toUnitId: _toUnit.id,
      toSymbol: _toUnit.symbol,
      inputValue: value,
      outputValue: convertedValue,
      timestamp: DateTime.now(),
    );

    _history.insert(0, item);
    if (_history.length > 50) {
      _history = _history.sublist(0, 50);
    }
    notifyListeners();
    await _storage.saveHistory(_history);
  }

  Future<void> deleteHistoryItem(String id) async {
    _history.removeWhere((historyItem) => historyItem.id == id);
    notifyListeners();
    await _storage.saveHistory(_history);
  }

  Future<void> clearHistory() async {
    _history.clear();
    notifyListeners();
    await _storage.saveHistory(_history);
  }
}
