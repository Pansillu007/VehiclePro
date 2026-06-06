import 'package:flutter_test/flutter_test.dart';
import 'package:vehicle_service_app/core/utils/json_utils.dart';

void main() {
  group('JsonUtils Robustness Tests', () {
    test('safeInt should handle null, strings, and doubles', () {
      expect(JsonUtils.safeInt(null), 0);
      expect(JsonUtils.safeInt(null, defaultValue: 10), 10);
      expect(JsonUtils.safeInt('123'), 123);
      expect(JsonUtils.safeInt(12.5), 12);
      expect(JsonUtils.safeInt('abc'), 0);
    });

    test('safeBool should handle various truthy/falsy values', () {
      expect(JsonUtils.safeBool(true), true);
      expect(JsonUtils.safeBool(1), true);
      expect(JsonUtils.safeBool('true'), true);
      expect(JsonUtils.safeBool(0), false);
      expect(JsonUtils.safeBool(null), false);
    });

    test('safeString should handle null', () {
      expect(JsonUtils.safeString(null), '');
      expect(JsonUtils.safeString(null, defaultValue: 'N/A'), 'N/A');
      expect(JsonUtils.safeString(42), '42');
    });
  });
}
