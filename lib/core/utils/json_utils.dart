/// Safe JSON coercion helpers — prevents null/num cast crashes.
class JsonUtils {
  JsonUtils._();

  static int safeInt(dynamic value, {int defaultValue = 0}) {
    if (value == null) return defaultValue;
    if (value is int) return value;
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value) ?? defaultValue;
    return defaultValue;
  }

  static double safeDouble(dynamic value, {double defaultValue = 0}) {
    if (value == null) return defaultValue;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? defaultValue;
    return defaultValue;
  }

  static String safeString(dynamic value, {String defaultValue = ''}) {
    if (value == null) return defaultValue;
    return value.toString();
  }

  static bool safeBool(dynamic value, {bool defaultValue = false}) {
    if (value == null) return defaultValue;
    if (value is bool) return value;
    if (value is int) return value != 0;
    if (value is String) {
      return value.toLowerCase() == 'true' || value == '1';
    }
    return defaultValue;
  }

  static Map<String, dynamic> safeMap(dynamic value) {
    if (value is Map<String, dynamic>) return value;
    if (value is Map) return Map<String, dynamic>.from(value);
    return {};
  }

  static List<dynamic> safeList(dynamic value) {
    if (value is List) return value;
    if (value is Map<String, dynamic>) {
      if (value['data'] is List) return value['data'] as List;
      if (value['data'] is Map && (value['data'] as Map)['data'] is List) {
        return (value['data'] as Map)['data'] as List;
      }
    }
    return [];
  }

  static List<Map<String, dynamic>> safeMapList(dynamic value) {
    return safeList(value)
        .whereType<Map>()
        .map((e) => Map<String, dynamic>.from(e))
        .toList();
  }

  static Map<String, dynamic>? extractDataMap(dynamic response) {
    if (response is! Map) return null;
    final map = Map<String, dynamic>.from(response);
    if (map['data'] is Map) {
      return Map<String, dynamic>.from(map['data'] as Map);
    }
    return map;
  }
}
