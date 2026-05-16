import 'dart:convert';

import 'package:http/http.dart' as http;

class GroqService {
  //API constants
  static const String _baseUrl =
      "https://api.groq.com/openai/v1/chat/completions";

  static const String _model = "llama-3.1-8b-instant";

  //api key
  final String _apiKey;
  GroqService({required String apiKey}) : _apiKey = apiKey;

  //send message to groq api and return the response
  Future<String> sendMessage(String content) async {
    try {
      //make http req to groq api
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: _getHeaders(),
        //body: _getRequestBody(content),
        body: jsonEncode({
          "model": _model,
          "messages": [
            {"role": "user", "content": content},
          ],
          "max_tokens": 200,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data["choices"][0]["message"]["content"];
      } else {
        print(response.body);
        throw Exception(
          "Failed to get response from groq: ${response.statusCode}",
        );
      }
    } catch (e) {
      throw Exception("Api Error $e");
    }
  }

  //create headers
  Map<String, String> _getHeaders() => {
    "Authorization": "Bearer $_apiKey",
    "Content-Type": "application/json",
  };

  //format request body according to groq...
  String _getRequestBody(String content) => jsonEncode({
    "model": _model,
    "messages": [
      {"role": "user", "content": content},
    ],
  });
}
