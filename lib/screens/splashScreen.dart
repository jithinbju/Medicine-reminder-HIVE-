import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'homepage.dart';
import 'loginscreen.dart';
import 'onboardingscreen.dart';

class SplashScreen extends StatefulWidget {
   SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer( Duration(seconds: 2), () {
      checkNavigation();
    });
  }

  Future<void> checkNavigation() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isOnboarded = prefs.getBool('isOnboarded') ?? false;
    bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

    if (isLoggedIn) {
      // ✅ If user has logged in before → Go directly to Home
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) =>  Homepage()),
      );
    } else if (!isOnboarded) {
      // First time user → Show onboarding
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) =>  OnboardingScreen()),
      );
    } else {
      // Onboarded but not logged in → Go to login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/doctors.jpg", height: 220),
             SizedBox(height: 20),
            RichText(
              text:  TextSpan(
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                children: [
                  TextSpan(text: "Med", style: TextStyle(color: Colors.black)),
                  TextSpan(
                    text: "On",
                    style: TextStyle(color: Colors.lightGreen, fontSize: 34),
                  ),
                  TextSpan(text: "Time", style: TextStyle(color: Colors.black)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
