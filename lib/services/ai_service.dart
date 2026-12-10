
import 'dart:convert';
import 'package:http/http.dart' as http;

/// Set this to your own HTTPS backend URL.
/// Never put an AI provider secret/API key in this Flutter app.
class AiService {
  static const String backendBaseUrl = String.fromEnvironment(
    'QUICKNOTE_BACKEND_URL',
    defaultValue: '',
  );

  Future<String> processNote({
    required String note,
    required String action,
  }) async {
    if (backendBaseUrl.isEmpty) {
      throw StateError('QUICKNOTE_BACKEND_URL is not configured');
    }

    final uri = Uri.parse('$backendBaseUrl/ai/note');

    final response = await http
        .post(
          uri,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'note': note,
            'action': action,
          }),
        )
        .timeout(const Duration(seconds: 40));

    if (response.statusCode != 200) {
      throw Exception('AI backend error: ${response.statusCode}');
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;

    return (data['result'] as String?) ?? 'No result returned.';
  }
}
