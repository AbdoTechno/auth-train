abstract class BaseApiService {
  Future<dynamic> get(String endpoint, String baseUrl, String token);
  Future<dynamic> post(
    String baseUrl, 
    String endpoint,
    {
    Map<String, dynamic>? body,
  });
}
