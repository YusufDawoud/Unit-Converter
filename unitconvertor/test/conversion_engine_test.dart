import 'package:flutter_test/flutter_test.dart';
import 'package:multi_converter/data/converter_catalog.dart';
import 'package:multi_converter/services/conversion_engine.dart';
import 'package:multi_converter/state/converter_controller.dart';

void main() {
  group('ConversionEngine', () {
    test('converts kilometers to miles accurately', () {
      final length = ConverterCatalog.byId('length');
      final km = length.unitById('km');
      final mi = length.unitById('mi');

      final result = ConversionEngine.convert(
        category: length,
        from: km,
        to: mi,
        value: 5.0,
      );

      expect(result, closeTo(3.106855, 0.0001));
    });

    test('converts Celsius to Fahrenheit and Kelvin', () {
      final temp = ConverterCatalog.byId('temperature');
      final c = temp.unitById('c');
      final f = temp.unitById('f');
      final k = temp.unitById('k');

      expect(
        ConversionEngine.convert(category: temp, from: c, to: f, value: 100),
        closeTo(212, 0.0001),
      );
      expect(
        ConversionEngine.convert(category: temp, from: c, to: k, value: 0),
        closeTo(273.15, 0.0001),
      );
      expect(
        ConversionEngine.convert(category: temp, from: f, to: c, value: -40),
        closeTo(-40, 0.0001),
      );
      final rankine = temp.unitById('r');
      expect(
        ConversionEngine.convert(
          category: temp,
          from: rankine,
          to: c,
          value: 491.67,
        ),
        closeTo(0, 0.0001),
      );
    });

    test('converts offline reference currency', () {
      final currency = ConverterCatalog.byId('currency');
      final usd = currency.unitById('usd');
      final eur = currency.unitById('eur');

      final eurResult = ConversionEngine.convert(
        category: currency,
        from: usd,
        to: eur,
        value: 100,
      );
      expect(eurResult, closeTo(92.0, 0.0001));

      final roundTrip = ConversionEngine.convert(
        category: currency,
        from: eur,
        to: usd,
        value: eurResult,
      );
      expect(roundTrip, closeTo(100.0, 0.0001));
    });

    test('converts number bases across BIN/OCT/DEC/HEX', () {
      final res = ConversionEngine.convertNumberBase('FF', 16);
      expect(res, isNotNull);
      expect(res![2], '11111111');
      expect(res[8], '377');
      expect(res[10], '255');
      expect(res[16], 'FF');
    });

    test('returns null for invalid number base digits', () {
      expect(ConversionEngine.convertNumberBase('102', 2), isNull);
      expect(ConversionEngine.convertNumberBase('89', 8), isNull);
    });

    test('favorite pairs reset input and history entries restore input', () {
      final controller = ConverterController();
      controller.setInputText('123');

      controller.openPair(
        categoryId: 'length',
        fromUnitId: 'm',
        toUnitId: 'ft',
      );

      expect(controller.inputText, '1');

      controller.openPair(
        categoryId: 'length',
        fromUnitId: 'm',
        toUnitId: 'ft',
        initialValue: '250',
      );

      expect(controller.inputText, '250');
    });
  });
}
