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
      appBar: AppBar(
        title: Text(widget.title),
      ),
      body: Container(
        color: Colors.amber,

        // margin: EdgeInsets.all(11),// margin container ke bhar space deta hai(isme margin charo tarf se equally 11 ka dega)

        margin: EdgeInsets.only(top: 5),// aab se me ye only margin top se 5px ka dega 

        child: Padding(
          padding: EdgeInsets.all(11),
          child: Text(
            'Hello world',
            style: TextStyle(fontSize: 25, color: Colors.redAccent),
          ),
        ),
      ),
    );
  }
}
