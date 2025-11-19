import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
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
  var _width = 200.0;
  var _height = 100.0;

  bool flag =
      true; // button par click kar ne par animaton on off hone ka logic hai

  Decoration myDecor = BoxDecoration(
    color: Colors.blueAccent,
    borderRadius: BorderRadius.circular(2),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              width: _width,
              height: _height,
              duration: Duration(seconds: 2),
              decoration: myDecor,
              curve: Curves.bounceIn,// ye anomation ke timinng me hone wala process ko slow down ya fast me extra animation deta hai
              
            ),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (flag) {
                    //animation ka logic hai ye
                    _width = 100.0;
                    _height = 200.0;
                    flag = false;
                    myDecor = BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(21),
                    );
                  } else {
                    _width = 200.0;
                    _height = 100.0;
                    flag = true;
                    myDecor = BoxDecoration(
                      color: Colors.blueGrey,
                      borderRadius: BorderRadius.circular(2),
                    );
                  }
                });
              },
              child: Text("Animate"),
            ),
          ],
        ),
      ),
    );
  }
}
