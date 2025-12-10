import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SameVariableAnimationPage extends StatelessWidget {
  const SameVariableAnimationPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Same Variable Animation with Lottie')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Lottie.asset('assets/animations/flying_bird.json'),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
