import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:foody/login.dart';

import 'bottomnavigationbar.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  bool _isChecked = false;
  final formkey = GlobalKey<FormState>();
  final emailcontroller = TextEditingController();
  final passwordcontroller = TextEditingController();
  final confirmpasswordcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Form(
            key: formkey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                //Main Image
                SizedBox(height: 23),
                Center(
                  child: Image(
                    image: AssetImage(
                      "assets/images/foody_delivery_app_dark.png",
                    ),
                    height: 200,
                  ),
                ), //centered
                SizedBox(height: 20),
                Text(
                  "Email Address",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                TextFormField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: "Enter your email address",
                    border: OutlineInputBorder(),
                    // prefixIcon: Icon(Icons.email),
                  ),
                  controller: emailcontroller,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Enter valid mailID";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 18),
                Text(
                  //Passwprd----------------------------------------------
                  "Password",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                TextFormField(
                  controller: passwordcontroller,
                  validator: ((value) {
                    if (value == null || value.isEmpty) {
                      return "Enter password";
                    }
                    return null;
                  }),
                  obscureText: true,
                  keyboardType: TextInputType.visiblePassword,
                  decoration: InputDecoration(
                    hintText: "Enter your password",
                    border: OutlineInputBorder(),
                    // prefixIcon: Icon(Icons.lock),
                    suffixIcon: Icon(CupertinoIcons.eye_slash_fill),
                  ),
                ),
                SizedBox(height: 18),
                Text(
                  //confirm password------------------------------------
                  "Confirm Password",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                TextFormField(
                  controller: confirmpasswordcontroller,
                  validator: ((value) {
                    if (value == passwordcontroller.text) {
                      return null;
                    }
                    return "Enter same password";
                  }),
                  obscureText: true,
                  keyboardType: TextInputType.visiblePassword,
                  decoration: InputDecoration(
                    hintText: "Enter your password",
                    suffixIcon: Icon(Icons.visibility_off),
                    border: OutlineInputBorder(),
                  ),
                ),
                Column(
                  children: [
                    Row(
                      children: [
                        Checkbox(
                          // Checkbox-----------------------------------
                          value: _isChecked,
                          onChanged: (value) {
                            setState(() {
                              _isChecked = value ?? false;
                            });
                          },
                          activeColor: Theme.of(context).colorScheme.primary,
                        ),
                        ///////////------------------------
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(top: 12),
                            child: Column(
                              children: [
                                const Row(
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
                                const Row(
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
                    ElevatedButton(
                      //Signup Button
                      onPressed: () {
                        if (formkey.currentState!.validate()) {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Bottomnavigationbar(),
                            ),
                            (route) => false,
                          );
                        }
                      },
                      child: const Text("Sign Up"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange,
                        foregroundColor: Colors.white,
                      ),
                    ),
                    SizedBox(height: 40),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Already have an account?"),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Loginpage(),
                              ),
                            );
                          },
                          child: Text(
                            "Sign In",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.deepOrange,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
