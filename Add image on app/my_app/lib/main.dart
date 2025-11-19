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
    // This method is rerun every time setState is called, for instance as done

    return Scaffold(
      appBar: AppBar(
        
        title: Text("hello"),
      ),
      //create a folder his name assets and inside this create a folder images in top of folder (project name of your folder)
      body:Center(// go the line of(63) in a file of (pubspec.yaml) this and remove the comments and set the path of folder and imag
        child:Container(
          width: 400,
          height:300,
        child:Image.asset("assets/images/Screenshot_2025-09-06_02_05_31.png")
        ),
        )
      
      



    );
  }
}
