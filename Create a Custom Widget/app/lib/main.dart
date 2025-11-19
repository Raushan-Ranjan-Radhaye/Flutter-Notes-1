import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'widgets/rounded_btn.dart';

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
      appBar: AppBar(),
      body: Center(
        child: RoundedBtn(
          btnName: 'Click Me',
          icon: const Icon(Icons.lock),
          callback: () {
            if (kDebugMode) {
              print('Button Clicked');
            }
          },
          textStyle: const TextStyle(fontSize: 16),
        ),
      ),
    );
  }
}
