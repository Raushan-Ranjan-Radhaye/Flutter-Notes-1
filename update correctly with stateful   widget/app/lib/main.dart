import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var no1Controller = TextEditingController();
  var no2Controller = TextEditingController();
  var result = "";


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: SingleChildScrollView(
        child: Container(
          color: Colors.cyan,
          constraints: BoxConstraints(minHeight: MediaQuery.of(context).size.height - kToolbarHeight),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextField(
                    keyboardType: TextInputType.number, // phone ka jo keyboard open hoga na wo number ka hoga
                    controller: no1Controller,
                  ),
                  TextField(
                    keyboardType: TextInputType.number,
                    controller: no2Controller,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(21.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                                onPressed: () {
                                  try {
                                    var no1 = double.parse(no1Controller.text.toString());
                                    var no2 = double.parse(no2Controller.text.toString());

                                    var sum = no1 + no2;

                                    result = "sum of $no1 and $no2 is $sum";
                                    setState(() {});
                                    print("Sum is $sum");
                                  }
                                  catch (e) {
                                    result = "Invalid input";
                                    setState(() {});
                                  }
                                },
                                child: Text('Add'),
                              ),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                                onPressed: () {
                                  try {
                                    var no1 = double.parse(no1Controller.text.toString());
                                    var no2 = double.parse(no2Controller.text.toString());

                                    var diff = no1 - no2;

                                    result = "difference of $no1 and $no2 is $diff";
                                    setState(() {});
                                  } catch (e) {
                                    result = "Invalid input";
                                    setState(() {});
                                  }
                                },
                                child: Text('Subtract'),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                                onPressed: () {
                                  try {
                                    var no1 = double.parse(no1Controller.text.toString());
                                    var no2 = double.parse(no2Controller.text.toString());

                                    var prod = no1 * no2;

                                    result = "product of $no1 and $no2 is $prod";
                                    setState(() {});
                                  } catch (e) {
                                    result = "Invalid input";
                                    setState(() {});
                                  }
                                },
                                child: Text('Multiply'),
                              ),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                                onPressed: () {
                                  try {
                                    var no1 = double.parse(no1Controller.text.toString());
                                    var no2 = double.parse(no2Controller.text.toString());

                                    if (no2 == 0) {
                                      result = "Cannot divide by zero";
                                    } else {
                                      var quot = no1 / no2;
                                      result = "quotient of $no1 and $no2 is $quot";
                                    }
                                    setState(() {});
                                  } catch (e) {
                                    result = "Invalid input";
                                    setState(() {});
                                  }
                                },
                                child: Text('Divide'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.all(21),
                    child: Text(
                      result,
                      style: TextStyle(fontSize: 25, color: Colors.amberAccent),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
