import 'package:flutter/material.dart';
import 'package:smart_expnase_tracker/widgets/custom_text.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color(0xff3AA89D),
        automaticallyImplyLeading: false,
        title: CustomText(
          text: 'Profile',
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      body: Text("Profile Screen"));
  }
}