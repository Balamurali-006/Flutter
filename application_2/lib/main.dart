// import 'package:flutter/material.dart';
// void main(){
  
//   runApp(
//     MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: MycounterApp(),
//       ),
//   );
// }


// class MycounterApp extends StatefulWidget {
//   const MycounterApp({super.key});

//   @override
//   State<MycounterApp> createState() =>  _MycounterAppState();
// }


// class  _MycounterAppState extends State <MycounterApp> {

//   final TextEditingController lenin = TextEditingController();
//   String name = '';
//   bool lement = false;
//   @override
//   Widget build(BuildContext context) {
    
//     return Scaffold(
//         appBar: AppBar(
//           title: Text(
//             "APPLICATION",
//             style: TextStyle(
//               color: Colors.blue
//             ),
//           ),
//           backgroundColor: Colors.deepOrange,
//           centerTitle: true,
//         ),

        
//         body: Container(
//           padding: EdgeInsets.all(100),
//           decoration: BoxDecoration(
           
//           ),
//           child: Column(
//   mainAxisAlignment: MainAxisAlignment.center,
//   children: [
//   TextField(
//     controller: lenin,
//     decoration: InputDecoration(
//       prefixIcon: Icon(Icons.access_alarm_outlined),
//       hintText: "Enter your name : ",
//     ),
//   ),
//   SizedBox(height: 20),
//   ElevatedButton(
//     onPressed: () {
//       setState(() {
//         name = lenin.text;
//         lement = true;  // ✅ This must refer to class-level variable
//       });
//     },
//     child: Text("Submit"),
//   ),
//   SizedBox(height: 20),
//   if(lement)
//   Text(
//     "Name: $name" "",
//     style: TextStyle(fontSize: 20),
//   ),
// ],
//         ), 
//       ) 
//     ) ;
//   }
// }


// class function extends StatelessWidget {
//   const function({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container();
//   }
// }


// import 'package:flutter/material.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatefulWidget {
//   @override
//   State<MyApp> createState() => _MyAppState();
// }

// class _MyAppState extends State<MyApp> {
//   // This widget is immutable and does not manage any state.
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Stateless Widget Example',
//       home: Scaffold(
//         appBar: AppBar(
//           title: Text('Welcome'),
//         ),
//         body: Center(
//           child: Text(
//             'Hello, Lenin! 👋',
//             style: TextStyle(fontSize: 24),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

void main() {
  runApp(ToggleExample());
}

class ToggleExample extends StatefulWidget {
  @override
  _ToggleExampleState createState() => _ToggleExampleState();
}

class _ToggleExampleState extends State<ToggleExample> {
  bool isSwitched = false;

  void toggleLight() {
    setState(() {
      isSwitched = !isSwitched;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: isSwitched ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(
          title: Text('Toggle Button Example'),
          backgroundColor: Colors.deepPurple,
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: toggleLight,
          child: Icon(Icons.power_settings_new),
          tooltip: 'Toggle Theme',
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                isSwitched ? 'Light is ON ' : 'Light is OFF ',
                style: TextStyle(fontSize: 24),
              ),
              SizedBox(height: 20),
              Switch(
                value: isSwitched,
                onChanged: (value) => toggleLight(),
                activeColor: Colors.green,
                inactiveThumbColor: Colors.grey,
              ),
              SizedBox(height: 40),

              ElevatedButton(
                onPressed: toggleLight,
                child: Text("Elevated Button"),
              ),
              TextButton(
                onPressed: toggleLight,
                child: Text("Text Button"),
              ),
              OutlinedButton(
                onPressed: toggleLight,
                child: Text("Outlined Button"),
              ),
              IconButton(
                icon: Icon(Icons.lightbulb_outline),
                color: Colors.amber,
                iconSize: 30,
                onPressed: toggleLight,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
