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
    return Scaffold(
      appBar: AppBar(title: Text('Hello')),
      body: Row(// mainAxisAlignment:MainAxisAlignment.center,
        children: [
          Expanded(
            flex: 2,// flex me dense se ye 2 ka ratio me area ko divide karega
            child:
            Container(
              width: 50,
              height: 100,
              color: Colors.blue
            ),
          ),
          Expanded(
            flex: 7,// Aur Isko 7 ke ratio me divide me
            child:
            Container(
              height: 100,
              width: 50,
              color: Colors.amber
              ),
          ),
          Container(
            height: 100,
            width: 50,
            color: Colors.redAccent
            ),
          Expanded( // ye khali space pura le lega all to all (ham isne ander aur koi element hoga to wo usko waise hi chod kar aage ka lega)
            child:
            Container(
              height: 100,
              width: 50,
              color: Colors.pink
            ),
          ),
        ],
      ),
    );
  }
}
