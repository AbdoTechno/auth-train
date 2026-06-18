import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:train_api/services/base_api_service.dart';

class AuthApiService extends BaseApiService {
  @override
  Future<dynamic> get(String endpoint, String baseUrl, String token) {
    // TODO: implement get
    throw UnimplementedError();
  }

  @override
  Future<dynamic> post(
    String baseUrl,
    String endpoint, {
    Map<String, dynamic>? body,
  }) async {
    final uri = Uri.https(baseUrl, endpoint);
    final response = await http.post(
      uri,
      body: jsonEncode(body),
      headers: {
        "accept": "application/json",
        "Content-Type": "application/json",
      },
    );
    print('Request URI: $uri');
    print('Request body: ${jsonEncode(body)}');
    print('Response status: ${response.statusCode}');
    print('Response body: ${response.body}');

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    }

    throw Exception(
      'Failed to post data: ${response.statusCode}. ${response.body}',
    );
  }
}
