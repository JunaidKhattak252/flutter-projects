import 'dart:convert';
import 'package:http/http.dart' as http;

const String APP_TOKEN =
    "sbx:mpWbk2ELBjWm3p18uqCQbMTo.QwCbEnbhhTYYV59YVPzIZ0Rp0UNy9GHG"; // 👈 Only token
const String BASE_URL = "https://api.sumsub.com";

Future<String?> generateSdkToken(String userId) async {
  final url = Uri.parse("$BASE_URL/resources/accessTokens/sdk");

  final body = jsonEncode({
    "ttlInSecs": 600,
    "userId": userId,
    "levelName": "id_and_selfie",
  });

  final headers = {
    "Content-Type": "application/json",
    "X-App-Token": APP_TOKEN, // 👈 nothing else
  };

  final response = await http.post(url, headers: headers, body: body);

  if (response.statusCode == 200 || response.statusCode == 201) {
    final json = jsonDecode(response.body);
    return json["token"];
  } else {
    print("❌ SDK Token request failed: ${response.statusCode}");
    print("Body: ${response.body}");
    return null;
  }
}
