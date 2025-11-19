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
      theme: ThemeData(

        // tested with just a hot reload.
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
      appBar: AppBar(
      


      title: Text("TEXT Style")
    
      ),
      body: Text('HelloFlutter Dehjud', style: TextStyle( // write a text on a body set a style
        fontSize: 25,// font size of
        color: Colors.lightBlue,// set a color of a font of text
        fontWeight:FontWeight.w800,//we are bold the text
        backgroundColor: Colors.greenAccent// set a background color of text
      ),)
  

    );
  }
}
