import 'dart:convert';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

const String backendUrl = "https://otp-python-backend.onrender.com/send-otp";

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  bool loading = false;

  // Generate 6-digit OTP
  String generateOtp() {
    final random = Random();
    return (100000 + random.nextInt(900000)).toString();
  }

  // Send OTP to backend
  Future<bool> sendOtp(String otp) async {
    final url = Uri.parse(backendUrl);

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
      },
      body: jsonEncode({
        "email": "balammuu0023@gmail.com", // fixed email since no input needed
        "otp": otp,
      }),
    );

    print("Status: ${response.statusCode}");
    print("Body: ${response.body}");

    return response.statusCode == 200;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Send OTP")),
      body: Center(
        child: SizedBox(
          width: 200,
          child: ElevatedButton(
            onPressed: loading
                ? null
                : () async {
                    setState(() => loading = true);

                    String otp = generateOtp();
                    bool result = await sendOtp(otp);

                    setState(() => loading = false);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          result
                              ? "OTP Sent Successfully!"
                              : "Failed to Send OTP",
                        ),
                      ),
                    );
                  },
            child: loading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text("Send OTP"),
          ),
        ),
      ),
    );
  }
}
