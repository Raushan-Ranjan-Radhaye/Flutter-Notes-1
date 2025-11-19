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
    var arrNames = [
      'ram',
      'ramanjaun',
      'raushan',
      'ranjan',
      'ram',
      'ramanjaun',
      'raushan',
      'ranjan',
      'ram',
      'ramanjaun',
      'raushan',
      'ranjan',
    ];

    return Scaffold(
      appBar: AppBar(title: Text("hello")),
      body: ListView.separated(
        itemBuilder: (context, index) {
          //iska use ham server se jo data ata hai usko ham array ke form me dekate hai
          return Text(
            arrNames[index],
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.w500),
          );
        },
        separatorBuilder: (context, index) {
          return Divider(height:100, thickness:4,);// array ke list me didvider separte kar ke dega
        },
        itemCount: arrNames.length,
      
        // reverse:true, iska use karne se array ka element reverse hojayega
      ),
    );
  }
}
