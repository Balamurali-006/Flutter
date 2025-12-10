import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SequencePage extends StatelessWidget {
  const SequencePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sequence Animation with Lottie')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Lottie Example - Local Asset",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Lottie.asset('assets/animations/laughing_cat.json'), // Local Lottie asset
        ],
      ),
    );
  }
}
