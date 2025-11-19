import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BMI Calculator',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const MyHomePage(title: 'BMI Calculator'),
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
  var ftController = TextEditingController();
  var inController = TextEditingController();
  var wtController = TextEditingController();
  var result = "";
  Color resultColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF00B4DB), Color(0xFF0083B0)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Container(
              width: 340,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  )
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.monitor_weight, size: 80, color: Colors.teal),
                  const SizedBox(height: 15),
                  const Text(
                    'BMI CALCULATOR',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                      color: Colors.teal,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Weight input
                  TextField(
                    controller: wtController,
                    decoration: InputDecoration(
                      labelText: "Enter your weight (kg)",
                      prefixIcon: const Icon(Icons.line_weight),
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    keyboardType: TextInputType.number,
                  ),

                  const SizedBox(height: 20),

                  // Height in feet
                  TextField(
                    controller: ftController,
                    decoration: InputDecoration(
                      labelText: "Enter your height (feet)",
                      prefixIcon: const Icon(Icons.height),
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    keyboardType: TextInputType.number,
                  ),

                  const SizedBox(height: 20),

                  // Height in inches
                  TextField(
                    controller: inController,
                    decoration: InputDecoration(
                      labelText: "Enter your height (inches)",
                      prefixIcon: const Icon(Icons.height_outlined),
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    keyboardType: TextInputType.number,
                  ),

                  const SizedBox(height: 30),

                  // Calculate button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _calculateBMI,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 6,
                      ),
                      child: const Text(
                        "CALCULATE BMI",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          letterSpacing: 1.2,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Result display
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: resultColor.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      result,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: resultColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _calculateBMI() {
    var wt = wtController.text.trim();
    var ft = ftController.text.trim();
    var inch = inController.text.trim();

    if (wt.isEmpty || ft.isEmpty || inch.isEmpty) {
      setState(() {
        result = "⚠️ Please fill all the required fields";
        resultColor = Colors.redAccent;
      });
      return;
    }

    var iwt = double.parse(wt);
    var iFt = double.parse(ft);
    var iInch = double.parse(inch);

    var totalInches = (iFt * 12) + iInch;
    var totalCm = totalInches * 2.54;
    var totalM = totalCm / 100;

    var bmi = iwt / (totalM * totalM);
    String msg;
    Color color;

    if (bmi > 25) {
      msg = "You are Overweight 😕";
      color = Colors.orangeAccent;
    } else if (bmi < 18.5) {
      msg = "You are Underweight 😔";
      color = Colors.blueAccent;
    } else {
      msg = "You are Healthy 😊";
      color = Colors.green;
    }

    setState(() {
      result = "Your BMI is ${bmi.toStringAsFixed(2)}\n$msg";
      resultColor = color;
    });
  }
}
