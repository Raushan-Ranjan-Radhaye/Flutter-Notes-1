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




      
      appBar: AppBar(title: Text('hello')),
      body: Center(
        child: InkWell(// iska help se ham kisi widget ko clickable bana skte hai
          onTap: () { // tab kar se run hoga ye function
            print('TAP on Container');
          },
          onLongPress: (){//longpress tap karne se ye function run hoga
            print('longpress on Container');
          },
          onDoubleTap: (){// double tap karne se ye function run hoga
            print('Double on Container');
          },
          child: Container(
            width: 200,
            height: 200,
            color: Colors.amber,
            child: Center(
              child:InkWell(// yahaa par ham text widget ko clickable bana rahe hai
                onTap: (){
                  print('Print text Widget');
                },
              child: Text(
                "Click Here",
                style:TextStyle(fontSize: 21, fontWeight:FontWeight.w700),// set a style to text
                ),),
            )
          )
        ),
      ),
    );
  }
}
