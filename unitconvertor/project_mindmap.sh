#!/usr/bin/env bash

cat <<'MINDMAP'
MY APP FLUTTER MOB
|
|-- lib/
|   |
|   |-- main.dart
|   |   |-- creates ConverterController
|   |   |-- calls controller.init()
|   |   |-- loads AppTheme
|   |   `-- starts MultiConverterApp
|   |           |
|   |           `-- starts HomeScreen
|   |
|   |-- data/
|   |   `-- converter_catalog.dart
|   |       |-- contains conversion categories
|   |       |-- contains units and symbols
|   |       |-- contains default source and target units
|   |       `-- provides icons, names, and accent colors
|   |
|   |-- models/
|   |   |-- conversion_category.dart
|   |   |   `-- describes one category and its units
|   |   |
|   |   |-- conversion_unit.dart
|   |   |   `-- describes one unit and its base factor
|   |   |
|   |   |-- favorite_pair.dart
|   |   |   `-- stores a saved category/unit pair
|   |   |
|   |   `-- conversion_history_item.dart
|   |       `-- stores an input, output, and conversion timestamp
|   |
|   |-- state/
|   |   `-- converter_controller.dart
|   |       |-- gets catalog data
|   |       |-- stores selected category and units
|   |       |-- stores input text
|   |       |-- stores favorites and history
|   |       |-- stores theme mode
|   |       |-- calls ConversionEngine for output
|   |       `-- calls StorageService to save/load data
|   |
|   |-- services/
|   |   |-- conversion_engine.dart
|   |   |   |-- standard conversion
|   |   |   |   `-- value x source factor / target factor
|   |   |   |-- currency conversion
|   |   |   |   `-- converts through the USD reference value
|   |   |   |-- temperature conversion
|   |   |   |   `-- converts through Celsius
|   |   |   |-- number formatting
|   |   |   `-- number-base conversion
|   |   |
|   |   `-- storage_service.dart
|   |       |-- loads SharedPreferences
|   |       |-- serializes favorites to JSON
|   |       |-- serializes history to JSON
|   |       `-- saves/loads theme mode
|   |
|   |-- theme/
|   |   `-- app_theme.dart
|   |       |-- creates light theme
|   |       `-- creates dark theme
|   |
|   |-- screens/
|   |   |-- home_screen.dart
|   |   |   |-- holds bottom navigation
|   |   |   |-- shows category search/list
|   |   |   |-- opens ConverterScreen
|   |   |   |-- opens BaseConverterScreen
|   |   |   |-- opens UtilitiesScreen
|   |   |   `-- opens HistoryFavoritesScreen
|   |   |
|   |   |-- converter_screen.dart
|   |   |   |-- reads state from ConverterController
|   |   |   |-- sends keypad actions to the controller
|   |   |   |-- opens UnitPickerSheet
|   |   |   |-- sends target-unit selection to the controller
|   |   |   |-- saves favorite -> controller -> storage
|   |   |   |-- saves history -> controller -> storage
|   |   |   `-- shows ResultBreakdownList
|   |   |
|   |   |-- base_converter_screen.dart
|   |   |   `-- input base -> ConversionEngine -> all target bases
|   |   |
|   |   |-- utilities_screen.dart
|   |   |   |-- BMI calculator -> local calculation
|   |   |   `-- Discount calculator -> local calculation
|   |   |
|   |   `-- history_favorites_screen.dart
|   |       |-- reads favorites/history from the controller
|   |       |-- removes a favorite -> controller -> storage
|   |       |-- deletes history -> controller -> storage
|   |       `-- reopens a saved pair -> ConverterScreen
|   |
|   `-- widgets/
|       |-- category_card.dart
|       |   `-- category data -> card UI -> tap callback
|       |
|       |-- numeric_keypad.dart
|       |   `-- key press -> ConverterScreen -> controller action
|       |
|       |-- result_breakdown_list.dart
|       |   `-- category/input/unit -> ConversionEngine -> equivalent values
|       |
|       `-- unit_picker_sheet.dart
|           `-- selected unit -> returns value -> ConverterScreen -> controller
|
`-- test/
    `-- conversion_engine_test.dart
        `-- tests ConversionEngine calculations

APPLICATION START FLOW
======================

main.dart
  |
  `--> create ConverterController
         |
         `--> controller.init()
                |
                |--> StorageService.loadFavorites()
                |--> StorageService.loadHistory()
                `--> StorageService.loadDarkMode()
                         |
                         `--> restore state -> notifyListeners()
                                  |
                                  `--> runApp(MultiConverterApp)
                                           |
                                           `--> build HomeScreen

CONVERSION FLOW
===============

ConverterCatalog
  |
  `--> supplies category and units
           |
           `--> HomeScreen -> user selects category
                    |
                    `--> ConverterController.selectCategory()
                             |
                             `--> selected category/unit state changes
                                      |
                                      `--> ConverterScreen rebuilds
                                               |
                                               `--> user enters value
                                                        |
                                                        `--> NumericKeypad
                                                                 |
                                                                 `--> controller.appendDigit()
                                                                          |
                                                                          `--> controller.parsedInput
                                                                                   |
                                                                                   `--> ConversionEngine.convert()
                                                                                            |
                                                                                            `--> formatted output
                                                                                                     |
                                                                                                     `--> ConverterScreen

FAVORITE FLOW
=============

User taps star
  |
  `--> ConverterScreen.onPressed
           |
           `--> ConverterController.toggleFavorite()
                    |
                    `--> update in-memory favorites
                             |
                             `--> notifyListeners()
                                      |
                                      `--> StorageService.saveFavorites()
                                               |
                                               `--> SharedPreferences

HISTORY FLOW
============

User taps bookmark or equals
  |
  `--> ConverterController.saveCurrentToHistory()
           |
           `--> create ConversionHistoryItem
                    |
                    `--> insert newest item at index 0
                             |
                             `--> keep at most 50 items
                                      |
                                      `--> notifyListeners()
                                               |
                                               `--> StorageService.saveHistory()
                                                        |
                                                        `--> SharedPreferences

THEME FLOW
==========

User taps theme button
  |
  `--> ConverterController.toggleTheme(platformBrightness)
           |
           `--> update ThemeMode
                    |
                    `--> notifyListeners()
                             |
                             `--> StorageService.saveDarkMode()
                                      |
                                      `--> MultiConverterApp rebuilds
                                               |
                                               `--> AppTheme light/dark theme

PROJECT DATA FLOW SUMMARY
=========================

converter_catalog.dart
  --> provides data
      --> converter_controller.dart
          --> manages state
              --> conversion_engine.dart
                  --> calculates results
                      --> converter_screen.dart
                          --> displays to user

User actions
  --> screen/widgets
      --> converter_controller.dart
          --> conversion_engine.dart OR storage_service.dart
              --> screen rebuild
                  --> updated UI
MINDMAP
