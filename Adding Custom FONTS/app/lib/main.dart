import 'package:flutter/material.dart';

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
      theme: ThemeData(),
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
    return Scaffold(
      appBar: AppBar(title: Text("Hello World")),
      body: Center(
        child: Text(
          'Hello World Raushan Ranjan thrtgh ',
          style: TextStyle(fontFamily: 'FontMain', fontWeight:FontWeight.w500, fontSize:55),
        ),
      ),
    );
  }
}




                                                    // importanat read

// hamko agar app me custom khud ka font style dena hai to browser me search kar na hai (fonts)
// kisi bhi website se font ko download kar ke usko unzipe kar na hoga us ke baad us file ka path dekar 
//assets me paste kar nahi hai
//pubspec.yaml me edit kar nahi hai (74) ke asss pass line me

// important (ttf) extension file add kar na hai file me se