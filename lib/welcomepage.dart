import 'package:flutter/material.dart';
import 'package:applogin/signup.dart';


class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height;
    
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset("image.jpg", fit: BoxFit.fill),
          ),
          Center(
            child: Column(
              children: [
                SizedBox(height: height * 0.35),
                Text("Welcome back"),
                SizedBox(height: height * 0.015),
                Text("Enter your details"),
                SizedBox(height: height * 0.5),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    minimumSize: Size(200, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignUpPage()),
                    );
                  },
                  child: Text("Next"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}