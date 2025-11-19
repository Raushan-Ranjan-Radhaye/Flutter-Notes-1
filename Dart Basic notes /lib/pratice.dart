//ham void ke ander hi sab coding karnge
import 'dart:io';

void main() {
  //OUTPUT
  print('Welcome to dart');
  //used to print the output in console or print the value

  stdout.write("Enter Your Name"); //both are same to print the output

  //INPUT
  var name = stdin
      .readLineSync(); // It is used to Take the input throw user used this method
  print("Welcome, $name");

  // Decalreration of Varible

  //WE are decalre a varible but never be assigine a value then (?) write in variable in dart
  int? a;
  print(a);

  //Assigin value in varible
  int b = 5;
  print(b);

  // we are never be store big integer value in (int) datatype then we are also ised bigint
  // int c = 552857252752252752752;
  // print(c);

  BigInt d;
  d = BigInt.parse('5543543545125413541354444441325413254125455555');
  print(d);

  //double value
  //used to stote decimal value
  double percentage = 787987987.56456;
  print(percentage);

  //num value
  //used to store the decimal or integer value both
  num hello = 56469.5674;
  print(hello);

  //boolen value
  //used to store the boolen value 1 or 0 both
  bool isLogin = false;
  print(isLogin);

  //                          var variable take
  String names = "raman";
  //we are normal declare a variable as a string

  var subject =
      "math"; // we are declare (var) but not mention datatype we are set which data then var are automatic define datatype
  // subject = 7;//yaha par ham subject ko ye varible string jaisea lega kuki ham first time me isko string set kiya hai
  //agar ham subject me koi alag data ko store karenge to wo error dega kuiki first time isme string data store hai

  var raus;

  raus = 55; //int

  raus = "hello"; //string

  raus = false; //blooen
  print(raus);
  //we are used smae varible in multiples time to take as different datatypes in (var.)

  //Functions

  var myc = MyClass();
}

class MyClass {
  //Declaration
  void printName(String name) {
    //Definiation
    print(name);
  }

  int add() {
    int a, b;
    a = 2;
    b = 4;
    int sum = a + b;
    return sum;
  }

}

