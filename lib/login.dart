import 'package:flutter/material.dart';
import 'package:foody/pages/home.dart';
import 'package:foody/signup.dart';

import 'bottomnavigationbar.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  bool _isChecked = false;
  final formkey = GlobalKey<FormState>();
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepOrange,
      body: SafeArea(
        bottom: false,
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 43),

              Image(
                image: const AssetImage("assets/images/foody_delivery_app.png"),
                height: 176,
              ),

              const SizedBox(height: 20),

              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                    boxShadow: [
                      BoxShadow(color: Colors.blueGrey, offset: Offset(1, 5)),
                    ],
                  ),

                  child: Padding(
                    padding: const EdgeInsets.only(
                      top: 67,
                      left: 35,
                      right: 26,
                    ),

                    child: Form(
                      key: formkey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Email
                          const Text(
                            "Email Address",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 22.5,
                            ),
                          ),

                          const SizedBox(height: 8),

                          TextFormField(
                            controller: emailcontroller,
                            keyboardType: TextInputType.emailAddress,
                            decoration: InputDecoration(
                              hintText: "Enter your email address",
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.email),
                            ),
                            validator: (value){
                              if(value== null || value.isEmpty){
                                return " enter your email ";
                              }
                              return null ;
                            },
                          ),

                          const SizedBox(height: 20),

                          // Password
                          const Text(
                            "Password",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 22.5,
                            ),
                          ),

                          const SizedBox(height: 8),

                          TextFormField(
                            controller: passwordcontroller,
                            obscureText: true,
                            decoration: InputDecoration(
                              hintText: "Enter your password",
                              border: OutlineInputBorder(),
                              prefixIcon: Icon(Icons.lock),
                              suffixIcon: Icon(Icons.visibility_off),
                            ),
                            validator: (value){
                              if(value == null || value.isEmpty){
                                return "Please enter valid password";
                              }
                              return null;
                            },
                          ),

                          const SizedBox(height: 5),

                          // Forgot Password
                          Row(
                            children: [
                              const Spacer(),
                              Text(
                                "Forgot password?",
                                style: TextStyle(
                                  color: Colors.blueGrey,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 5),

                          // Agreement
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Checkbox(
                                value: _isChecked,
                                onChanged: (value) {
                                  setState(() {
                                    _isChecked = value ?? false;
                                  });
                                },
                                activeColor: Theme.of(
                                  context,
                                ).colorScheme.primary,
                              ),

                              const Expanded(
                                child: Padding(
                                  padding: EdgeInsets.only(top: 12),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          Row(
                                            children: [
                                              Text("I've read and agreed to"),
                                              SizedBox(width: 5),
                                              Text(
                                                "User Agreement ",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.deepOrange,
                                                ),
                                              ),
                                              Text("and"),
                                            ],
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Text(
                                            "Privacy Policy",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: Colors.deepOrange,
                                            ),
                                          ),
                                          Text("."),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Center(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.deepOrange,
                                foregroundColor: Colors.white,
                              ),
                              onPressed: () {
                                if(formkey.currentState!.validate()){
                                  Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => Bottomnavigationbar(),), (route) => false,);
                                }
                              },
                              child: Text("Sign in"),
                            ),
                          ),
                          SizedBox(height: 100),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Don't have an account ?"),
                              SizedBox(width: 5),
                              TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => Signup(),
                                    ),
                                  );
                                },
                                child: Text(
                                  "Sign Up",
                                  style: TextStyle(
                                    color: Colors.deepOrange,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
