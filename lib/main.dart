import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:gekijo/firebase_options.dart';
import 'package:gekijo/widget/layout.dart';

void main()async{
  
await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
);

runApp(Gekijo());
}


class Gekijo extends StatelessWidget {
  const Gekijo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:LayOut(),
       );
  }
}