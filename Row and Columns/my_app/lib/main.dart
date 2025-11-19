import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});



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
      appBar: AppBar(

        title: Text("hello"),
      ),

      body: Container(
        height: 400,
        color: Colors.blue,
        child: Row(// also be use column
        
          // Rows wala ke kiya hai sab row me set hoga (mainAxisAlignment) iska use kare ne se

        // mainAxisAlignment:MainAxisAlignment.spaceEvenly ,// divide the space equally in between element
        // mainAxisAlignment:MainAxisAlignment.spaceAround ,// divide the space equally but starting and ending point are also provoid the space
        // mainAxisAlignment:MainAxisAlignment.spaceBetween ,// divided the equally in element but not taken space staring and ending
        // mainAxisAlignment:MainAxisAlignment.center ,//all items are come to center
        // mainAxisAlignment:MainAxisAlignment.end ,// all items are shifted to end
        // mainAxisAlignment:MainAxisAlignment.start ,//by default are set





        //Colmns wise hoga ye element ka arrangement (crossAxisAlignment)

        // crossAxisAlignment: CrossAxisAlignment.center,
        // crossAxisAlignment: CrossAxisAlignment.start,
        // crossAxisAlignment: CrossAxisAlignment.end,
        





        children: [
          Text("A", style: TextStyle(fontSize:25),),
          Text("B", style: TextStyle(fontSize:25),),
          Text("C", style: TextStyle(fontSize:25),),
          Text("D", style: TextStyle(fontSize:25),),
          Text("E", style: TextStyle(fontSize:25),),
          
          ElevatedButton(onPressed: (){}, child: Text('Text Click'))
        ],
      ),

    )



    
    );
  }
}
