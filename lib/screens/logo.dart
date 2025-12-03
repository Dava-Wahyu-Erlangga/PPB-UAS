import 'package:flutter/material.dart';
import 'package:trash2cash/screens/login.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: LogoPage(),
  ));
}

class LogoPage extends StatelessWidget {
  const LogoPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Navigate to RecycleScreen after 5 seconds
    Future.delayed(Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginPage()),
      );
    });

    return Scaffold(
      backgroundColor: const Color(0xFFFFF8E7), // Background color
      body: Center(
        child: Image.asset(
          'images/TRASH 1.png', // Your logo image
          width: 200,  // Logo size
          height: 200, // Logo size
        ),
      ),
    );
  }
}