import 'package:flutter/material.dart';
import 'package:smart_expnase_tracker/widgets/custom_text.dart';


class CustomSnackBar{

  void showMessage(String msg,Color  c,BuildContext ctx){
        ScaffoldMessenger.of(ctx).showSnackBar(
        SnackBar(
          backgroundColor:c,
          content: CustomText(text: msg, fontSize: 15, fontWeight: FontWeight.bold),
          )
        );
  }
}