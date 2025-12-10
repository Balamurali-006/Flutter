import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;

Future<void> sendOtpEmail(String email) async {
  final otp = 1000 + Random().nextInt(9000); // Random 4-digit OTP

  final url = Uri.parse("https://otp-python-backend.onrender.com/send-otp");

  final response = await http.post(
    url,
    headers: {"Content-Type": "application/json"},
    body: jsonEncode({
      "email": email,
      "otp": otp.toString(),
    }),
  );

  print("OTP = $otp");
  print("Response = ${response.body}");
}
