import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: OtpTestScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class OtpTestScreen extends StatefulWidget {
  @override
  State<OtpTestScreen> createState() => _OtpTestScreenState();
}

class _OtpTestScreenState extends State<OtpTestScreen> {
  final TextEditingController emailController = TextEditingController();
  String serverResponse = "";
  String generatedOtp = "";

  Future<void> sendOtpEmail(String email) async {
    final otp = (1000 + Random().nextInt(9000)).toString();

    final url = Uri.parse("https://otp-python-backend.onrender.com/send-otp");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "otp": otp}),
    );

    setState(() {
      generatedOtp = otp;
      serverResponse = response.body;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Test OTP Sender"),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Enter Email:", style: TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                hintText: "Enter your email",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                sendOtpEmail(emailController.text.trim());
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: const Text("Send OTP", style: TextStyle(fontSize: 18)),
            ),

            const SizedBox(height: 20),
            Text("Generated OTP: $generatedOtp",
                style: TextStyle(fontSize: 16, color: Colors.black87)),
            const SizedBox(height: 10),
            Text("Server Response:\n$serverResponse",
                style: TextStyle(fontSize: 16, color: Colors.blueGrey)),
          ],
        ),
      ),
    );
  }
}
