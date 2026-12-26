import 'dart:convert';
import 'package:http/http.dart' as http;

/// Service for interacting with the Groq Chat Completions API.
class GroqService {
  // Replace with your Groq API key from console.groq.com
  static const String _apiKey = 'xxxxxxxx';
  static const String _baseUrl =
      'https://api.groq.com/openai/v1/chat/completions';

  /// Sends [prompt] to the Groq LLM and returns the generated text or an error message.
  Future<String> generateText(String prompt) async {
    if (_apiKey.isEmpty || _apiKey == 'xxxxxxxx') {
      return 'Error: Please add your Groq API key in groq_service.dart';
    }

    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': 'meta-llama/llama-4-scout-17b-16e-instruct',
          'messages': [
            {
              'role': 'system',
              'content':
                  'You are an expert Indian Law tutor helping law students prepare for their exams. Be concise, accurate, and helpful.',
            },
            {'role': 'user', 'content': prompt},
          ],
          'max_tokens': 2048,
          'temperature': 0.7,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final choices = data['choices'] as List<dynamic>;
        return (choices.first['message']['content'] as String?) ??
            'No response generated.';
      } else {
        final error = jsonDecode(response.body) as Map<String, dynamic>;
        return "Error: ${error['error']?['message'] ?? response.statusCode}";
      }
    } catch (e) {
      return 'Error: $e';
    }
  }

  /// Summarizes extracted PDF text using structured bullet points.
  Future<String> summarizeText(String text) async {
    final prompt = '''Please summarize the following text clearly and concisely:
- Highlight key points using bullet points
- Use **bold** for important terms
- Keep the summary well-structured
- If there are any case references, laws, or important data, mention them

Text to summarize:
$text''';
    return generateText(prompt);
  }
}
