import 'dart:convert';

import 'package:http/http.dart' as http;

class N8nService {
  static const String webhookUrl =
      'https://engyflutter.app.n8n.cloud/webhook/FreshCartAssistant2';

  static Future<String> sendMessage({
    required String message,
    required String sessionId,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(webhookUrl),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'message': message,
          'sessionId': sessionId,
        }),
      );

      if (response.statusCode >= 200 &&
          response.statusCode < 300) {
        if (response.body.isEmpty) {
          return 'No response from assistant.';
        }

        try {
          final data = jsonDecode(response.body);

          if (data is Map<String, dynamic>) {
            return data['output']?.toString() ??
                data['response']?.toString() ??
                data['message']?.toString() ??
                data['text']?.toString() ??
                data['answer']?.toString() ??
                response.body;
          }

          return data.toString();
        } catch (_) {
          return response.body;
        }
      }

      throw Exception(
        'n8n Error ${response.statusCode}: ${response.body}',
      );
    } catch (e) {
      throw Exception(
        'Connection failed: $e',
      );
    }
  }
}