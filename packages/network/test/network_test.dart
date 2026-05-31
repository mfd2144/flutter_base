import 'package:network/network.dart';
import 'package:test/test.dart';

void main() {
  group('NetworkException', () {
    test('UnauthorizedException has correct message', () {
      const e = UnauthorizedException();
      expect(e.message, contains('Unauthorized'));
    });

    test('ServerException.fromStatusCode', () {
      final e = ServerException.fromStatusCode(500);
      expect(e.message, contains('500'));
    });
  });
}
