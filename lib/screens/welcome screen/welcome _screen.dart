
// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_application_12/screens/create%20account%20screen/create_account%20screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
      child:
      Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [ 
         Container(
      height: 100,
      width: 100,
      decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: Colors.grey.shade100,
      ),
      child: Image(image: AssetImage('assets/images/logo.png')),
      ),
        const SizedBox(height: 20),
        const Text(
            "Shoppe",
      style: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.bold,
      ),
      ),
        const SizedBox(height: 10),
        const Text(
          "Beautiful eCommerce UI Kit\nfor your online store",
      textAlign: TextAlign.center,
      style: TextStyle(
      fontSize: 16,
      color: Colors.grey,
       ),
       ),
       const SizedBox(height: 60),
            SizedBox(
       width: double.infinity,
       height: 55,
       child: ElevatedButton(
       style: ElevatedButton.styleFrom(
       backgroundColor: Colors.blue,
       shape: RoundedRectangleBorder(
       borderRadius: BorderRadius.circular(30),
       ),
       ),
        onPressed: () {
           Navigator.push(
          context,
            MaterialPageRoute(
        builder: (context) => const CreateAccountScreen(),
       ),
       ); 
    },
        child: const Text(
            "Let's get started",
        style: TextStyle(fontSize: 18),
        ),
        ),
        ),
         const SizedBox(height: 20),
           Row(  
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
        const Text(
          "I already have an account",
        style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(width: 10),
              CircleAvatar(radius: 16,
        backgroundColor: Colors.blue,
        child: const Icon(Icons.arrow_forward,color: Colors.white,size: 18,
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

 
