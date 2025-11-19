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
      appBar: AppBar(
        title: Text('fyrtgy'),
      ),
      body: Column(
        children: [
          Expanded(
            child: GridView.count(
              crossAxisCount: 3,// yaha par ham ye ham jitna bhi container denge na usko ye row wise arrange kaerga jitna bhi ismw container hai usko
              crossAxisSpacing: 11,// yaha par ham column wise padding de rahi hai 
              mainAxisSpacing: 11,// ye hamko row wise padding dega 11 ka

              children: [//isko ham container me dal rahi hai to sab ek container me aa ke arrange hoga
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(color: Colors.amber,),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(color: Colors.pink,),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(color: Colors.red,),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(color: Colors.black12,),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(color: Colors.blue,),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(color: Colors.amber,),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(color: Colors.brown.shade900,),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(color: Colors.deepOrange,),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(color: Colors.green,),
                ),
              ],
            ),
          ),
          Container(
            height: 200,
          ),
          Container(
            height: 100,
            child: GridView.extent(maxCrossAxisExtent: 100, crossAxisSpacing: 11,
            //(extent) ye row wise iske ander ka element ko arrange karega (100) height ke ander
            children: [
              Container(color: Colors.amber),
              Container(color: Colors.red),
              Container(color: Colors.blue),
              Container(color: Colors.pink),
              Container(color: Colors.black12),
              Container(color:  Colors.green),
              Container(color: Colors.cyanAccent),
            ],),
          )
        ],
      ),
    );
  }
}
