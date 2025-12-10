import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Async Login Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: LoginPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  String _statusMessage = "Press the button to start login process";
  bool _isLoading = false;

  Future<void> _simulateLoginProcess() async {
    setState(() {
      _isLoading = true;
      _statusMessage = "Verifying credentials...";
    });

    // Step 1: Verify credentials (2 seconds delay)
    await Future.delayed(Duration(seconds: 2));

    setState(() {
      _statusMessage = "Fetching user profile...";
    });

    // Step 2: Fetch user profile (3 seconds delay)
    await Future.delayed(Duration(seconds: 3));

    setState(() {
      _statusMessage = "Loading dashboard...";
    });

    // Step 3: Load dashboard content (4 seconds delay)
    await Future.delayed(Duration(seconds: 4));

    setState(() {
      _statusMessage = "✅ Login Successful!!!!";
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Async Login Simulation'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _statusMessage,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: _isLoading ? null : _simulateLoginProcess,
                child: Text("Login"),
              ),
              if (_isLoading) ...[
                const SizedBox(height: 20),
                CircularProgressIndicator(),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
