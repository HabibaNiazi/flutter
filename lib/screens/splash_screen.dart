
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:gekijo/screens/onboarding.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 4),(){
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Onboarding()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter, // upar se start

            end: Alignment.bottomCenter, // nichy end
            colors: [
              Color(0xFFA77693), // Upar ka color
              Color(0xFF174871), // Nichy ka color
            ],
          ),
        ),

        //App name
        child: Center(
          child: Text(
            "Gekijō",
            style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 40,
              color: Colors.white,
              fontFamily: 'bebasNeue',
            ),
          ),
        ),
      ),
    );
  }
}
