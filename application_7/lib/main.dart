import 'dart:math';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MaterialApp(
    home: OTPTestPage(),
    debugShowCheckedModeBanner: false,
  ));
}

class OTPTestPage extends StatefulWidget {
  const OTPTestPage({super.key});

  @override
  State<OTPTestPage> createState() => _OTPTestPageState();
}

class _OTPTestPageState extends State<OTPTestPage> {
  final TextEditingController emailController = TextEditingController();
  bool isLoading = false;

  // 🔥 Function to send OTP
  Future<void> sendOtpEmail(String email) async {
    setState(() => isLoading = true);

    final otp = 1000 + Random().nextInt(9000); // Generate 4-digit OTP
    print("Generated OTP = $otp");

    final url = Uri.parse("https://otp-backend-bwfk.onrender.com/send-otp");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "otp": otp.toString()}),
    );

    setState(() => isLoading = false);

    // 🔥 Print response for debugging
    print("Response = ${response.body}");

    if (response.statusCode == 200) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("OTP Sent Successfully!")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Failed to send OTP!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Email OTP Test"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Enter Email to receive OTP:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            // Email Input
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Email",
              ),
            ),

            const SizedBox(height: 20),

            // Send OTP Button
            ElevatedButton(
              onPressed: isLoading
                  ? null
                  : () {
                      final email = emailController.text.trim();
                      if (email.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Enter email first")),
                        );
                      } else {
                        sendOtpEmail(email);
                      }
                    },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
              child: isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text(
                      "Send OTP",
                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
