/// Placeholder API manager for FlutterFlow-compatible backend wiring.
abstract final class ApiManager {
  static Future<Map<String, dynamic>> makeApiCall({
    required String callName,
    Map<String, dynamic>? variables,
  }) async {
    throw UnimplementedError(
      'Configure API calls in lib/backend/api_requests/ before use.',
    );
  }
}
