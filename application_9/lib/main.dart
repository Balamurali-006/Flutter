  import 'package:flutter/material.dart';

  void main() {
    runApp(const MainApp());
  }

  class MainApp extends StatelessWidget {
    const MainApp({super.key});

    @override
    Widget build(BuildContext context) {
      return const MaterialApp(
        home: Scaffold(
          body: Center(
            child: AnimatedBox(),
          ),
        ),
      );
    }
  }

  class AnimatedBox extends StatefulWidget {
    const AnimatedBox({super.key});

    @override
    State<AnimatedBox> createState() => _AnimatedBoxState();
  }

  class _AnimatedBoxState extends State<AnimatedBox> {
    bool _isExpanded = false;

    void _toggleBox() {
      setState(() {
        _isExpanded = !_isExpanded;
      });
    }

    @override
    Widget build(BuildContext context) {
      return GestureDetector(
        onTap: _toggleBox,
        child: AnimatedContainer(
          duration: const Duration(seconds: 1),
          curve: Curves.easeInOut,
          width: _isExpanded ? 200 : 100,
          height: _isExpanded ? 200 : 100,
          color: _isExpanded ? Colors.blue : Colors.red,
          child: const FlutterLogo(size: 50),
        ),
      );
    }
  }
