import 'package:flutter/material.dart';
import 'dart:math';
import 'package:flutter/foundation.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Experiment 11',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Experiment11(),
    );
  }
}

class Experiment11 extends StatefulWidget {
  @override
  State<Experiment11> createState() => _Experiment11State();
}

class _Experiment11State extends State<Experiment11> {
  int _count = 0;
  String _taskStatus = "Press the button to start the heavy task";

  // Function to increment counter
  void _incrementCounter() {
    setState(() {
      _count++;
    });
  }

  // Heavy computation task
  int heavyCalculation(int value) {
    int sum = 0;
    for (int i = 0; i < 100000000; i++) {
      sum += Random().nextInt(10);
    }
    return sum + value;
  }

  // Run heavy task using compute()
  Future<void> _runHeavyTask() async {
    setState(() {
      _taskStatus = "Processing heavy task...";
    });

    int result = await compute(heavyCalculation, 5);

    setState(() {
      _taskStatus = "✅ Task Completed! Result: $result";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('UI Testing & Background Task'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // UI TESTING SECTION
            Text('🔹 UI Testing Demo', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 15),
            Text('Count: $_count', style: TextStyle(fontSize: 22)),
            if (_count >= 5)
              Text('High Count!', style: TextStyle(fontSize: 18, color: Colors.green)),
            SizedBox(height: 15),
            ElevatedButton(
              onPressed: _incrementCounter,
              child: Text('Increment Counter'),
            ),

            Divider(height: 40, thickness: 2),

            // BACKGROUND TASK SECTION
            Text('🔹 Background Task Optimization', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 15),
            Text(_taskStatus, textAlign: TextAlign.center, style: TextStyle(fontSize: 18)),
            SizedBox(height: 15),
            ElevatedButton(
              onPressed: _runHeavyTask,
              child: Text('Run Heavy Task'),
            ),
          ],
        ),
      ),
    );
  }
}
