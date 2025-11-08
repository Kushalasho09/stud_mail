import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ApiKeyView extends StatefulWidget {
  const ApiKeyView({super.key});

  @override
  State<ApiKeyView> createState() => _ApiKeyViewState();
}

class _ApiKeyViewState extends State<ApiKeyView> {
  final TextEditingController apiKeyController = TextEditingController();
  bool isLoading = false;

  // 🔹 Validate the Brevo API key by hitting the /account endpoint
  Future<bool> validateApiKey(String apiKey) async {
    final url = Uri.parse('https://api.brevo.com/v3/account');
    try {
      final response = await http.get(
        url,
        headers: {'api-key': apiKey},
      );

      if (response.statusCode == 200) {
        return true; // ✅ Valid key
      } else {
        return false; // ❌ Invalid key
      }
    } catch (e) {
      return false; // ❌ Network error or other issue
    }
  }

  void onContinuePressed() async {
    final key = apiKeyController.text.trim();

    if (key.isEmpty) {
      Get.snackbar(
        'API Key Required',
        'Please enter your Brevo API key to continue.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF003366), // Dark blue
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
        duration: const Duration(seconds: 3),
        icon: const Icon(Icons.info_outline, color: Colors.white),
      );
      return;
    }

    setState(() => isLoading = true);
    bool isValid = await validateApiKey(key);
    setState(() => isLoading = false);

    if (isValid) {
      Get.toNamed('/home');
    } else {
      Get.snackbar(
        'Invalid Key',
        'The Brevo API key you entered is not valid. Please double-check and try again.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color(0xFF003366),
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
        icon: const Icon(Icons.error_outline, color: Colors.white),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Setup API Key',
          style: TextStyle(
            fontFamily: 'KantumruyPro',
            fontWeight: FontWeight.w700, // Bold
            color: Colors.white,
          ),
        ),
        backgroundColor: const Color(0xFF003366), // dark blue
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 40, left: 20.0, right: 20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Enter your Brevo API key',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'KantumruyPro',
                fontSize: 20,
                fontWeight: FontWeight.w700, // bold
                color: Color(0xFF003366),
              ),
            ),
            const SizedBox(height: 24),

            // Text Field
            TextField(
              controller: apiKeyController,
              decoration: InputDecoration(
                hintText: 'Paste your API key here',
                hintStyle: const TextStyle(
                  fontFamily: 'KantumruyPro',
                  fontWeight: FontWeight.w400, // regular
                ),
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding:
                const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide:
                  const BorderSide(color: Color(0xFF003366), width: 1.5),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide:
                  const BorderSide(color: Color(0xFF003366), width: 2),
                ),
              ),
              style: const TextStyle(
                fontFamily: 'KantumruyPro',
                fontWeight: FontWeight.w500, // medium
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 30),

            // Continue Button
            ElevatedButton(
              onPressed: isLoading ? null : onContinuePressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF003366),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: isLoading
                  ? const SizedBox(
                height: 22,
                width: 22,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
                  : const Text(
                'Validate & Continue',
                style: TextStyle(
                  fontFamily: 'KantumruyPro',
                  fontSize: 16,
                  fontWeight: FontWeight.w600, // semi-bold
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
