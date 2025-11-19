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
        title: Text("hello"),
      ),


      body: Center(
        // child: Container(//ham container me dal kar circle ka size ko increase kar te hai
          // width:100,
          // height:100,
          child: CircleAvatar(// isis me ham image ko circule conatiner me laga te hai
            child:Text("name", style: TextStyle(color: Colors.cyanAccent, fontSize: 50),),
            // yaya par yese image me lik bhi sakte hai
            backgroundImage:AssetImage('assets/images/Screenshot_2025-09-14_23_31_31.png'),
            backgroundColor:Colors.green,
            radius:100,// ham yaha par circle ka radius ko incraeses kiya hai
            // minRadius:50,//agar koi image ka size kaam hai to minum 50 hoga hi hoga usse kaam nahi hoga
            // maxRadius: 50, vice veras of minradius
          ),
        ),
      // )
    );
  }
}
