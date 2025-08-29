import 'package:flutter/material.dart';

class History extends StatelessWidget {
  const History({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter, // starts from top
            end: Alignment.bottomCenter, // ends at bottom
            colors: [
              Color(0xFFA77693), // top color
              Color(0xFF174871), // bottom color
            ],
          ),
        ),
        child: const Center(
          child: Text(
            "History Page",
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
