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
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Center widget'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // Th
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
    
      
    });
  }

  @override
  Widget build(BuildContext context) {
  





    return Scaffold(
      appBar: AppBar(
        title:Text('Hello'),// title  show on top


      ),
      // body:Center(// center ke ander ham child banake ham isme dalange to ye jo bhi center ke ander hoga usko center me karega
      //   child:
      //   Text("hello world", style: TextStyle(fontSize: 25),),
      //   // set a style
      // )
      

    body:Center( /// center ke ander likne se ye container ko center position kaerga
      child: Container(/// div hai
        width: 200,
        height:100,
        color :Colors.blueAccent,// give the color of div
        child :Center(child:Text('This is a container', style: TextStyle(color:Colors.red),),)
        // ham yaha par div ke ander child banke usme text like hai aur use texy ko div me center kiya hai






      )
    ),




    );
  }
}
