import 'package:flutter/material.dart';
import 'same_variable_multiple_animations.dart';
import 'sequence_page.dart';
import 'staggered_animation_replication.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Animations Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: Brightness.light,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        appBarTheme: const AppBarTheme(
          elevation: 4,
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      home: const HomePage(),
      routes: {
        'sequence': (_) => const SequencePage(),
        'StaggeredAnimationReplication': (_) =>
            const StaggeredAnimationReplication(),
        'SameVariableAnimationPage': (_) => const SameVariableAnimationPage(),
      },
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter Animation Examples"),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade50, Colors.blue.shade100],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            children: [
              _buildButton(
                context,
                label: "Laughing Cat Sequence Animation",
                icon: Icons.timeline,
                routeName: 'sequence',
              ),
              const SizedBox(height: 16),
              _buildButton(
                context,
                label: "paperplane Staggered Animation",
                icon: Icons.animation,
                routeName: 'StaggeredAnimationReplication',
              ),
              const SizedBox(height: 16),
              _buildButton(
                context,
                label: "Flying Bird Same Variable Animation",
                icon: Icons.loop,
                routeName: 'SameVariableAnimationPage',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildButton(BuildContext context,
      {required String label,
      required IconData icon,
      required String routeName}) {
    return ElevatedButton.icon(
      onPressed: () => Navigator.of(context).push(_createRoute(routeName)),
      icon: Icon(icon, size: 20),
      label: Text(label),
    );
  }

  /// Custom page transition animation
  Route _createRoute(String routeName) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) {
        switch (routeName) {
          case 'sequence':
            return const SequencePage();
          case 'StaggeredAnimationReplication':
            return const StaggeredAnimationReplication();
          case 'SameVariableAnimationPage':
            return const SameVariableAnimationPage();
          default:
            return const HomePage();
        }
      },
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;
        var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
    );
  }
}
