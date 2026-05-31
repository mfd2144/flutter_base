import 'package:core/core.dart';
import 'package:test/test.dart';

void main() {
  group('StringExtensions', () {
    test('capitalize', () {
      expect('hello'.capitalize, 'Hello');
      expect(''.capitalize, '');
    });

    test('isValidEmail', () {
      expect('user@example.com'.isValidEmail, isTrue);
      expect('invalid'.isValidEmail, isFalse);
    });

    test('nullIfEmpty', () {
      expect(''.nullIfEmpty, isNull);
      expect('abc'.nullIfEmpty, 'abc');
    });
  });

  group('Result', () {
    test('Success.when returns success branch', () {
      const result = Success(42);
      final out = result.when(success: (d) => d * 2, failure: (_) => -1);
      expect(out, 84);
    });

    test('Failure.when returns failure branch', () {
      final result = Failure<int>(Exception('oops'));
      final out = result.when(success: (d) => d, failure: (_) => -1);
      expect(out, -1);
    });

    test('map transforms Success', () {
      const result = Success(3);
      expect(result.map((d) => d.toString()).dataOrNull, '3');
    });
  });
}
