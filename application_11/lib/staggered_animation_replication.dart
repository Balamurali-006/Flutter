import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class StaggeredAnimationReplication extends StatelessWidget {
  const StaggeredAnimationReplication({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Staggered Animation with Lottie')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset('assets/animations/paperplane.json'),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
