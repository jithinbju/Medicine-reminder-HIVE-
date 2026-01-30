import 'package:flutter/material.dart';
import 'package:medicinerem/screens/loginscreen.dart';

class OnboardingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Spacer(),
            
              Image.asset(
                "assets/images/onboard.jpg",
                height: 250,
              ),
              SizedBox(height: 30),
             
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(
                   
                    fontWeight: FontWeight.bold,
                  ),
                  children: [
                    TextSpan(
                      text: "Your ",
                      style: TextStyle(color: Colors.black87,fontSize: 34),
                    ),
                    TextSpan(
text: 'Dose\n',
 style: TextStyle(color: Colors.lightGreen,fontSize: 34),
                    ),
                    TextSpan(
                      text: "Right On Time",
                      style: TextStyle(color: Colors.black87,fontSize: 29),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12),
              Text(
                "Stay on top of your health with smart medicine reminders. Our app makes sure you take every\n dose on time, every time.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
              ),
              Spacer(),
            
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                onPressed: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>LoginScreen()));
                },
                child: Text("Get Started", style: TextStyle(fontSize: 16)),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
