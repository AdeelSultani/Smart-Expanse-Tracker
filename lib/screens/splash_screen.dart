import 'dart:async';

import 'package:flutter/material.dart';
import 'package:smart_expnase_tracker/screens/onboarding_screen.dart';
import 'package:smart_expnase_tracker/widgets/custom_text.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
   Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => OnBoardingScreen()),
      );
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff369E94),
      body: Padding(padding: EdgeInsets.all(15),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
           Center(
             child: Image.asset(
              'assets/images/logo.png',
              width: 150,
              height: 150,
                       ),
           ),
           SizedBox(height: 30,),
           CustomText(text: 'Track Smart Spend Better', fontSize: 30, fontWeight: FontWeight.bold,color: Colors.white)
        ],
      ),),
    );
  }
}