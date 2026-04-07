import 'package:flutter/material.dart';
import 'package:smart_expnase_tracker/widgets/custom_text.dart';

class AddExpenseScreen extends StatelessWidget {
  const AddExpenseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color(0xff3AA89D),
        automaticallyImplyLeading: false,
        title: CustomText(
          text: 'Add Expanse',
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      body:Padding(padding: EdgeInsets.all(16),
      child: Column(
        children: [
           Center(
             child: Image.asset(
              'assets/images/expanse.png',
              width: 200,
              height: 250,
                       ),
           ),
        ],
      ),
      )
      );
  }
}