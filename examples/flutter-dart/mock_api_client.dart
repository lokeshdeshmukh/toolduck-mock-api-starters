import 'dart:convert';
import 'package:http/http.dart' as http;

/// Flutter / Dart client for ToolDuck Mock API (https://toolduck.in/mock-api/).
/// Convert JSON into Dart classes at https://toolduck.in/json-to-dart/
class MockUser {
  final int id;
  final String name;
  final String email;

  MockUser({required this.id, required this.name, required this.email});

  factory MockUser.fromJson(Map<String, dynamic> json) {
    return MockUser(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
    );
  }
}

class MockApiClient {
  final String baseUrl;
  final http.Client _client;

  MockApiClient(this.baseUrl, {http.Client? client})
      : _client = client ?? http.Client();

  Future<MockUser> fetchUser(int id, {String? scenario}) async {
    final normalized = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;
    final uri = Uri.parse('$normalized/users/$id');

    final headers = <String, String>{'Accept': 'application/json'};
    if (scenario != null && scenario.isNotEmpty) {
      headers['X-Mock-Scenario'] = scenario;
    }

    final response = await _client.get(uri, headers: headers);
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Mock API error (${response.statusCode}): ${response.body}');
    }

    final decoded = jsonDecode(response.body) as Map<String, dynamic>;
    return MockUser.fromJson(decoded);
  }
}
