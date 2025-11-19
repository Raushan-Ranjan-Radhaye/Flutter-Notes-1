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
      appBar: AppBar(backgroundColor: Colors.orange, title: Text(widget.title)),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          // colunn wiese scroll hoga
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0), // set a padding
                child: SingleChildScrollView(
                  // column me ham scrollview use kar sakte hai
                  scrollDirection: Axis.horizontal, // horizontal scroll

                  child: Row(
                    // row me ham horizontal scroll kar sakte hai
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 11),
                        height: 200,
                        width: 200,
                        color: Colors.blue,
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 11),
                        height: 200,
                        width: 200,
                        color: Colors.blue,
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 11),
                        height: 200,
                        width: 200,
                        color: Colors.blue,
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 11),
                        height: 200,
                        width: 200,
                        color: Colors.blue,
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 11),
                        height: 200,
                        width: 200,
                        color: Colors.blue,
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 11),
                        height: 200,
                        width: 200,
                        color: Colors.blue,
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 11),
                        height: 200,
                        width: 200,
                        color: Colors.grey,
                      ),
                      Container(
                        margin: const EdgeInsets.only(right: 11),
                        height: 200,
                        width: 200,
                        color: Colors.blue,
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 10),
                height: 200,
                width: 200,
                color: Colors.red,
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 10),
                height: 200,
                width: 200,
                color: Colors.green,
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 10),
                height: 200,
                width: 200,
                color: Colors.green,
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 10),
                height: 200,
                width: 200,
                color: Colors.green,
              ),
              Container(
                margin: const EdgeInsets.only(bottom: 10),
                height: 200,
                width: 200,
                color: Colors.green,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
