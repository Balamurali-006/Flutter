import 'package:flutter/material.dart';

void main() {
  final TextEditingController namecontroller = TextEditingController();
  final TextEditingController deptcontroller = TextEditingController();
  final TextEditingController quotecontroller = TextEditingController();

  String name = "";
  String dept = "";
  String quote = "";
  bool display = false;

  runApp(MaterialApp(
    home: DefaultTabController(
      length: 3,
      child: StatefulBuilder(builder: (context, setState) {
        int colorIndex = 0;
        final List<Color> colors = [const Color.fromARGB(255, 102, 90, 238), Colors.green, Colors.blue];
        Color currentColor = colors[colorIndex];

        return Scaffold(
          appBar: AppBar(
            title: Text("MY APPLICATION",
             style: TextStyle(color: Colors.white)),
            centerTitle: true,
            backgroundColor: const Color.fromARGB(255, 64, 58, 243),
            bottom: TabBar(
              tabs: [
                Tab(text: "Form"),
                Tab(text: "Background"),
                Tab(text: "BMI"),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    SizedBox(height: 20),
                    TextField(
                      controller: namecontroller,
                      decoration:
                          InputDecoration(labelText: "Enter your name : "),
                    ),
                    TextField(
                      controller: deptcontroller,
                      decoration:
                          InputDecoration(labelText: "Enter your dept : "),
                    ),
                    TextField(
                      controller: quotecontroller,
                      decoration: InputDecoration(
                          labelText: "Enter a one line quote : "),
                    ),
                    ElevatedButton(
                        onPressed: () {
                          setState(() {
                            name = namecontroller.text;
                            dept = deptcontroller.text;
                            quote = quotecontroller.text;
                            display = true;
                          });
                        },
                        child: Text("Show")),
                    if (display)
                      Container(
                        margin: EdgeInsets.only(top: 20),
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.orange[100],
                          border: Border.all(color: Colors.deepOrange),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Name: $name"),
                            Text("Department: $dept"),
                            Text("One line quote: $quote"),
                          ],
                        ),
                      ),
                  ],
                ),
              ),


              StatefulBuilder(builder: (context, setColorState) {
                return Container(
                  color: currentColor,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Sanjay kumar", style: TextStyle(fontSize: 24, color: Colors.white)),
                        SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () {
                            setColorState(() {
                              colorIndex = (colorIndex + 1) % colors.length;
                              currentColor = colors[colorIndex];
                            });
                          },
                          child: Text("Change Background"),
                        )
                      ],
                    ),
                  ),
                );
              }),



              Container(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Text(
                        "BMI Result",
                        style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text("Name: Sanjay kumar"),
                    Text("Age: 20"),
                    SizedBox(height: 10),
                    Text("Height: 170 cm"),
                    Text("Weight: 54 kg"),
                    SizedBox(height: 20),
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.lightBlue[50],
                        border: Border.all(color: Colors.blue),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        "Your BMI is 20.5 (Normal)",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    ),
  ));
}

