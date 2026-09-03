import 'dart:async';
import 'package:flutter/material.dart';
import 'package:foody/login.dart';
import 'package:foody/signup.dart';
import '../bottomnavigationbar.dart';
import '../pages/home.dart';

class Splashscr extends StatefulWidget {
  const Splashscr({super.key});

  @override
  State<Splashscr> createState() => _SplashscrState();
}

class _SplashscrState extends State<Splashscr> {
  @override
  void initState() { //load cheyyan
    super.initState();

    Timer(const Duration(seconds: 3), () {
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const Loginpage(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepOrange,
      body: SafeArea(
        child: Center(
          child: Image.asset(
            "assets/images/foody_delivery_app.png",
            height: 210,
            width: 210,
          ),
        ),
      ),
    );
  }
}