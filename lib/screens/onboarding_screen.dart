import 'package:flutter/material.dart';
import 'package:smart_expnase_tracker/screens/login_screen.dart';
import 'package:smart_expnase_tracker/screens/signup_screen.dart';
import 'package:smart_expnase_tracker/widgets/custom_button.dart';
import 'package:smart_expnase_tracker/widgets/custom_text.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(padding: EdgeInsets.all(15),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
           Center(
             child: Image.asset(
              'assets/images/person.png',
              width: 200,
              height: 250,
                       ),
           ),
           SizedBox(height: 30,),
           CustomText(text: 'spend smarter', fontSize: 36, fontWeight: FontWeight.bold,color: Color(0xff3AA89D),),
        
           CustomText(text: 'save more', fontSize: 36, fontWeight: FontWeight.bold,color: Color(0xff3AA89D),),
           SizedBox(height: 10,),
           CustomButton(title: 'Get Started', onPressed: (){
             Navigator.pushReplacement(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (_) =>
                                                      SignupScreen()),
                                            );
           }, width: 358, height: 64, borderRadius: 40,fontsize: 16,),
           SizedBox(height: 29,),
           Row(
            
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 90),
                child: CustomText(text: 'Already have account?', fontSize: 18, fontWeight: FontWeight.w500,color: Color(0xff3AA89D),),
              ),
               InkWell(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_)=>LoginScreen()));
                },
                child: CustomText(text: 'Log In', fontSize: 18, fontWeight:FontWeight.w500,color: Color(0xff3AA89D),)),
              
            ],
           )
        ], 
      ),),
    );
  }
}