import 'package:flutter_idensic_mobile_sdk_plugin/flutter_idensic_mobile_sdk_plugin.dart';

class VerificationServices {
  final String token =
      "_act-sbx-jwt-eyJhbGciOiJub25lIn0.eyJqdGkiOiJfYWN0LXNieC1hN2UwMzY0MS05NTE2LTQyNzItYWIzNy0xOGU1ZDA5NjM1YTItdjIiLCJ1cmwiOiJodHRwczovL2FwaS5zdW1zdWIuY29tIn0.-v2";

  //start verification
  Future<void> startVerification() async {
    // Generate fresh token for this user (for demo: using nameController as ID)
    // final token = await generateSdkToken(nameController.text);
    // if (token == null) {
    //   print("❌ Could not generate Sumsub token");
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     const SnackBar(content: Text("Verification failed: No token")),
    //   );
    //   return;
    // }

    // // Simple token refresh function
    Future<String> refreshToken() async {
      return token; // Same token for now
    }

    // Build the SDK
    final sdk = SNSMobileSDK.init(token, refreshToken).build();

    // Launch verification
    final result = await sdk.launch();

    // Print result
    print("Result: ${result.success}");
    print("Status: ${result.status}");
  }
}
