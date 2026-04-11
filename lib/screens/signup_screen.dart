import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smart_expnase_tracker/provider/auth_provider.dart';
import 'package:smart_expnase_tracker/screens/home_screen.dart';
import 'package:smart_expnase_tracker/screens/login_screen.dart';
import 'package:smart_expnase_tracker/screens/navigation_bar.dart';
import 'package:smart_expnase_tracker/widgets/custom_button.dart';
import 'package:smart_expnase_tracker/widgets/custom_snackbar.dart';
import 'package:smart_expnase_tracker/widgets/custom_text.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController emailcontroller = TextEditingController();
  TextEditingController passwordcontroller = TextEditingController();
  TextEditingController namecontroller = TextEditingController();
  TextEditingController phonecontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF5FAFA7),
              Color(0xFF3E8E86),
              Color(0xFF2C6E67),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: CustomText(
                text: 'Sign Up',
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Card(
              elevation: 100,
              child: Container(
                width: 300,
                height: 480,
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
                  children: [
                    CustomText(
                      text: 'Create New Account',
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.all(8),
                            child: TextFormField(
                              controller: namecontroller,
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                filled: true,
                                labelText: 'Name',
                                hintText: 'Name',
                                prefixIcon: Icon(
                                  Icons.person,
                                  color: Color(0xFF3AA89D),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              keyboardType: TextInputType.text,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter a name';
                                }
                                return null;
                              },
                            ),
                          ),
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
                                if (value == null || !value.contains('@')) {
                                  return 'Please enter a valid email';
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
                                labelText: 'Password',
                                hintText: '********',
                                prefixIcon: Icon(
                                  Icons.lock,
                                  color: Color(0xFF3AA89D),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              obscureText: true,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter a password';
                                }
                                return null;
                              },
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(8),
                            child: TextFormField(
                              controller: phonecontroller,
                              decoration: InputDecoration(
                                fillColor: Colors.white,
                                filled: true,
                                labelText: 'Phone',
                                hintText: '03........',
                                prefixIcon: Icon(
                                  Icons.phone,
                                  color: Color(0xFF3AA89D),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                ),
                              ),
                              keyboardType: TextInputType.phone,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter a phone number';
                                }
                                return null;
                              },
                            ),
                          ),
                          SizedBox(height: 20),
                          Consumer<AuthProvider>(
                            builder: (context, auth, child) {
                              return auth.isLoading
                                  ? CircularProgressIndicator(
                                      color: Colors.green,
                                    )
                                  : CustomButton(
                                      title: 'Signup',
                                      onPressed: () async {
                                        if (_formKey.currentState!.validate()) {
                                          String email =
                                              emailcontroller.text.trim();
                                          String password =
                                              passwordcontroller.text.trim();
                                          String name =
                                              namecontroller.text.trim();
                                          String phone =
                                              phonecontroller.text.trim();

                                          bool success = await auth.signup(
                                            email,
                                            password,
                                            name,
                                            phone,
                                          );

                                          if (success) {
                                            Navigator.pushReplacement(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (_) =>
                                                      HomePageWithNavBar()),
                                            );
                                          } else {
                                            CustomSnackBar().showMessage(
                                                'Signup Failed',
                                                Colors.red,
                                                context);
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
                          SizedBox(height: 15),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 50),
                          child: CustomText(
                            text: 'Already have account?',
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Color(0xff3AA89D),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => LoginScreen()),
                            );
                          },
                          child: CustomText(
                            text: 'Log In',
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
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