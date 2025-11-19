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
  var emailText =
      TextEditingController(); // ye ham mention kar rahi hai text ka decoration
  var passText = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('gfhgfh')),
      body: Center(
        child: Container(
          width: 300,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                keyboardType:TextInputType.phone,// user ka phone me mumber wala field ka kayboard open hoga 
                controller: emailText,
                // enabled:false,// disables hoga
                decoration: InputDecoration(
                  hintText: 'Enter Email',// filed me to show hoga fill kar ne se gayaab ho jayega
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: BorderSide(color: Colors.deepOrange, width: 3),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(21),
                    borderSide: BorderSide(color: Colors.deepOrange),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(21),
                    borderSide: BorderSide(color: Colors.deepOrange),
                  ),

                  // suffixText: "Username exits", // ye field me to show hoga par type kar ne par waha se gayab nahi hoga text
                  suffixIcon: IconButton(
                    icon: Icon(
                      Icons.remove_red_eye,
                      color: Colors.deepOrange,
                    ), //add the icon of eye
                    onPressed: () {},
                  ),
                  prefixIcon: Icon(
                    Icons.email,
                    color: Colors.amberAccent,
                  ), // add icon email inside of field
                ),
              ),

              Container(height: 21),

              TextField(
                controller: passText,
                obscureText: true,// password incurept  ho jaeyega
                obscuringCharacter: '%',// yaha par ham jo charater denge wo filed me jayega password ko inceuption me
                decoration: InputDecoration(
                  hintText: 'Enter Password here ....',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(21),
                    borderSide: BorderSide(color: Colors.deepOrange),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(21),
                    borderSide: BorderSide(color: Colors.black45, width: 2),
                  ),
                ),
              ),

              ElevatedButton(
                onPressed: () {// isis varible me sara value store hoga jo ham uper sew le rahi ahi print ho ne par dono ka value termonl me print hoga
                  String uEmail = emailText.text.toString();
                  String uPass = passText.text;

                  print("Email: $uEmail, Pass: $uPass");
                },
                child: Text("login",),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
