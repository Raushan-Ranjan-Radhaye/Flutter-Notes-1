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
  RangeValues values = RangeValues(0, 1);
  // ye 0 aur 1 se lekar range ko banaya hai values varible  me

  @override
  Widget build(BuildContext context) {
    RangeLabels labels = RangeLabels(
      values.start.toString(),
      values.end.toString(),
    );
    // ye label  ka ki sarting AUR ending point kaha tak ka hai
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Center(
        child: RangeSlider(
          values: values,
          labels: labels, // varible hai iska code uper huwa hai
          divisions:
              10, // starting aur end ka range ka value ko  show hoga didvid hokar 10 ratio me
          onChanged: (newValue) {
            setState(() {
              values = newValue;
            });
          },
        ),
      ),
    );
  }
}
