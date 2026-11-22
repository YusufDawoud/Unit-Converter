# unitconvertor

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Project Structure

The `lib` folder contains the application code. It is organized by responsibility:

- `data`: static application content and predefined conversion data.
- `models`: plain data structures used throughout the app.
- `screens`: top-level pages and user-facing calculator screens.
- `services`: conversion calculations and persistent storage operations.
- `state`: application state and user actions.
- `theme`: shared visual configuration.
- `widgets`: reusable interface components.

## File Goals and Purposes

### Entry Point

#### `lib/main.dart`

The application entry point.

- Initializes Flutter bindings.
- Creates `ConverterController`.
- Loads persisted favorites, history, and theme settings.
- Starts `MultiConverterApp`.
- Configures `MaterialApp`, themes, and the initial `HomeScreen`.

### Models

#### `lib/models/conversion_category.dart`

Defines `ConversionCategory`, the data structure for a conversion category.

It contains category metadata, supported units, UI properties, category type, and default source/target units. It also provides `unitById()` for finding a unit within the category.

#### `lib/models/conversion_unit.dart`

Defines `ConversionUnit`, the data structure for one conversion unit.

It contains the unit ID, display name, symbol, and optional `factorToBase` used by standard and currency conversion.

#### `lib/models/favorite_pair.dart`

Defines a saved favorite pair of conversion units.

It stores category, source unit, and target unit IDs. It also creates a unique pair key and supports JSON serialization for local storage.

#### `lib/models/conversion_history_item.dart`

Defines one saved conversion record.

It stores category details, source and target units, input/output values, and the conversion timestamp. It also supports conversion to and from JSON.

### Data

#### `lib/data/converter_catalog.dart`

Contains the application's predefined conversion catalog.

It declares categories and units for length, weight, temperature, currency, data, volume, area, speed, and time. It provides the static data used as the source of truth for available categories and units.

### State

#### `lib/state/converter_controller.dart`

Acts as the central state and action layer for conversion functionality.

It manages:

- The selected category and units.
- User input and calculated output.
- Favorites and conversion history.
- Light, dark, and system theme selection.
- Opening saved favorite or history entries.
- Swapping units and updating input.
- Saving and loading persistent data through `StorageService`.

Views listen to this class with `ListenableBuilder` or `ChangeNotifier` behavior and call its methods to change application state.

### Services

#### `lib/services/conversion_engine.dart`

Contains the pure conversion logic.

It handles:

- Standard factor-based conversions.
- Currency conversion using a USD reference base.
- Temperature conversion through Celsius.
- Number formatting.
- Number-base conversion from one base to binary, octal, decimal, and hexadecimal.

This file calculates results but does not manage state or widgets.

#### `lib/services/storage_service.dart`

Provides the application's local persistence layer.

It uses `SharedPreferences` to load and save favorites, conversion history, and theme preference. JSON data is serialized and restored by the corresponding model classes.

### Screens

#### `lib/screens/home_screen.dart`

The application's main screen and navigation shell.

It provides the category search and list, bottom navigation, theme toggle, utility screen, base converter, and history/favorites screen. It also controls navigation to individual converter screens.

#### `lib/screens/converter_screen.dart`

Displays the selected conversion category.

It shows source and target units, entered input and calculated output, the numeric keypad, all-unit equivalents, favorite controls, history controls, unit-picker actions, copying, and save-to-history behavior.

#### `lib/screens/base_converter_screen.dart`

Provides the number-base converter screen.

It accepts a value, lets the user select binary, octal, decimal, or hexadecimal as the source base, and displays the converted values for every supported base.

#### `lib/screens/utilities_screen.dart`

Provides utility calculators not based on the main conversion catalog.

Currently, it contains a BMI calculator and a discount-and-tax calculator. Each utility maintains its own local text inputs and calculated values.

#### `lib/screens/history_favorites_screen.dart`

Displays saved favorites and conversion history.

It allows the user to switch between favorites and history, remove entries, clear history, and reopen a saved conversion in `ConverterScreen`.

### Widgets

#### `lib/widgets/category_card.dart`

A reusable card for displaying one conversion category.

It shows the category icon, name, subtitle, and accent color, and forwards taps to the parent screen.

#### `lib/widgets/numeric_keypad.dart`

Provides the numeric keypad used by `ConverterScreen`.

It exposes callbacks for entering keys, backspacing, clearing input, and triggering the equals/save action. It can also display a plus/minus key for temperature conversion.

#### `lib/widgets/result_breakdown_list.dart`

Displays all equivalent unit values for the selected category and input.

It calculates each target value, formats it, supports selecting a target unit, and provides a copy action for the formatted result.

#### `lib/widgets/unit_picker_sheet.dart`

Provides a modal bottom sheet for choosing a source or target unit.

It supports search/filtering, selected-unit highlighting, and returns the chosen `ConversionUnit` to the calling screen.

## Architectural Flow

```text
Catalog and models
        |
        v
ConverterController -> ConversionEngine
        |
        v
Screens and reusable widgets
```

The catalog supplies available conversion data. The controller manages state and user actions. The conversion engine performs calculations. Services handle persistence. Screens compose the interface, while widgets provide reusable components.
