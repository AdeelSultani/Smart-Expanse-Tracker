import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smart_expnase_tracker/provider/auth_provider.dart';
import 'package:smart_expnase_tracker/screens/signup_screen.dart';
import 'package:smart_expnase_tracker/widgets/custom_button.dart';
import 'package:smart_expnase_tracker/widgets/custom_snackbar.dart';

import 'package:smart_expnase_tracker/widgets/custom_text.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF5FAFA7), // top (light teal)
              Color(0xFF3E8E86), // middle
              Color(0xFF2C6E67), // bottom (dark teal)
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Center(
              child: Image.asset(
                'assets/images/person.png',
                width: 150,
                height: 150,
              ),
            ),
            Card(
              elevation: 100,
              child: Container(
                width: 300,
                height: 400,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF5FAFA7), Colors.white],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 10,
                  children: [
                    CustomText(
                      text: 'WELCOME BACK',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    CustomText(
                      text: 'Sign to manage your budget',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),

                    // Form ki state track karne ke liye
                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.all(8),
                            child: TextFormField(
                              controller: emailcontroller,
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                filled: true,
                                labelText: 'Email',
                                hintText: 'abc@gmail.com',
                                prefixIcon: Icon(
                                  Icons.email,
                                  color: Color(0xFF3AA89D),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              keyboardType: TextInputType.emailAddress,
                              validator: (value) {
                                if (!value!.contains('@')) {
                                  return 'Enter a valid email';
                                }
                                return null;
                              },
                            ),
                          ),

                          Padding(
                            padding: EdgeInsets.all(8),
                            child: TextFormField(
                              controller: passwordcontroller,
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                filled: true,
                                labelText: 'password',
                                hintText: '********',
                                prefixIcon: Icon(
                                  Icons.lock,
                                  color: Color(0xFF3AA89D),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              keyboardType: TextInputType.emailAddress,
                              validator: (value) {
                                if (value == null) {
                                  return 'Enter a valid password';
                                }
                                return null;
                              },
                            ),
                          ),
                          SizedBox(height: 20),
                        Consumer<AuthProvider>(
  builder: (context, authProvider, child) {
    return authProvider.isLoading
        ? CircularProgressIndicator()
        : CustomButton(
            title: 'Login',
            onPressed: () async {
              if (_formKey.currentState!.validate()) {

                await authProvider.login(
                  emailcontroller.text,
                  passwordcontroller.text,
                );

                if (authProvider.errormsg == "success") {
                  Navigator.pushReplacementNamed(context, '/HomePageWithNavBar');
                } else {
                 CustomSnackBar().showMessage(authProvider.errormsg.toString(), Colors.red, context);
                }
              }
            },
            width: 250,
            height: 50,
            borderRadius: 30,
            fontsize: 20,
          );
  },
),
                          SizedBox(height: 29),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 65),
                          child: CustomText(
                            text: 'Dont have account?',
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Color(0xff3AA89D),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => SignupScreen()),
                            );
                          },
                          child: CustomText(
                            text: 'Sign Up',
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xff3AA89D),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
