import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';// custom time use kar ne ke liya import kiya hai

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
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
  @override
  Widget build(BuildContext context) {
    var time = DateTime.now();

    return Scaffold(
      appBar: AppBar(title: Text("fghre")),

      body: Center(
        child: Container(
          width: 200,
          height: 200,
          child: Column(
            children: [
              Text(
                // "Current Time: ${time.day}: ${time.hour}",// iska use ham kare bits me time show hota hai
                "Current Time: ${DateFormat( 'yMMMd' ).format(time)}",// iska use karte hai to hamko direct readable code deta hai
                style: TextStyle(fontSize: 25),
              ), // yaha par ham specific (time.day) value pass kar ke ham dek te hai
              ElevatedButton(
                onPressed: () {
                  setState(() {});
                },
                child: Text('Current Time'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}




// (intl: intl:^0.20.2) (43) line in include yaml in file
// set the latest version of (intl: intl:^0.20.2) throw search in browser (intl flutter)