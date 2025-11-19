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

      body: TextButton(//it is a text button are make
        child: Text('Click here'),// button ke ander ham yaya par text lik rahi hai
        onPressed: () {// fuction banya hai ki button par click karne par ye task perfrom hoga
          print('Text Button Tapped!');// button par click kartne par ke messge console me priny hoga
        },

        onLongPress: () {// long press karne par task perform hoga
          print('Long Pessed');//console print hoga
        },

      ),
    );
  }
}
