import 'package:flutter/material.dart';

class PasswordScreen extends StatefulWidget {
  const PasswordScreen({super.key});

  @override
  State<PasswordScreen> createState() => _PasswordScreenState();
}

class _PasswordScreenState extends State<PasswordScreen> {
  List<String> pin = ["", "", "", ""];

  void enterNumber(String value) {
    for (int i = 0; i < pin.length; i++) {
      if (pin[i].isEmpty) {
        setState(() {
          pin[i] = value;
        });
        break;
      }
    }
  }

  void deleteNumber() {
    for (int i = pin.length - 1; i >= 0; i--) {
      if (pin[i].isNotEmpty) {
        setState(() {
          pin[i] = "";
        });
        break;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
      child:Stack(
        children: [
          Positioned(
            top: -120,
            left: -80,
            child: Container(
              height: 250,
              width: 250,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: [ Color(0xFF2563EB),Color(0xFF1D4ED8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                ),
              ),
            ),
            ),
            Positioned(
            top: 40,
            left: -30,
            child: Container(
              height: 260,
              width: 200,
              decoration: BoxDecoration(color:Colors.blue.withOpacity(0.15),
              borderRadius: .circular(120),
              ),
            ),
            ),
            Positioned(
            top: -120,
            left: -40,
            child: Container(
              height: 120,
              width: 120,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: [ Color(0xFF2563EB),Color(0xFF1D4ED8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                ),
              ),
            ),
            ),
            Positioned(
            top: -60,
            left: -40,
            child: Container(
              height: 260,
              width: 260,
              decoration: BoxDecoration(color:Colors.blue.withOpacity(0.08),
              borderRadius: .circular(150),
              ),
            ),
            ),
            Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
      children: [

      const SizedBox(height: 80),
      const CircleAvatar(
      radius: 40,
      backgroundImage: NetworkImage(
          "https://i.pravatar.cc/150?img=3",
        ),
      ),

      const SizedBox(height: 20),

      const Text(
          "Hello,Customer!!",
      style: TextStyle(
      fontSize: 26,
      fontWeight: FontWeight.bold,
        ),
      ),
      const SizedBox(height: 10),
      const Text(
           "Type your password",
      style: TextStyle(color: Colors.grey),
        ),

       const SizedBox(height: 30),
           Row(
         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
         children: List.generate(4, (index) {
           return Container(
         height: 60,
         width: 60,
         alignment: Alignment.center,
         decoration: BoxDecoration(
         color: Colors.grey.shade100,
         borderRadius: BorderRadius.circular(12),
         ),
         child: Text(
            pin[index].isEmpty ? "" : "●",
          style: const TextStyle(fontSize: 24),
                 ),
               );
             }
            ),
         ),
          const Spacer(),
            Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          const Text(
               "Not you?",
          style: TextStyle(color: Colors.grey),
            ),
          const SizedBox(width: 10),
          CircleAvatar(
          radius: 18,
          backgroundColor: Colors.blue,
          child: const Icon(Icons.arrow_forward,
          color: Colors.white),
              )
            ],
          ),
          const SizedBox(height: 20),
            ],
          ),
        ),   
        ],
      ),
     ),
    );
  }
  Widget buildRow(List<String> numbers) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: numbers.map((n) => buildButton(n)).toList(),
    );
  }
  Widget buildButton(String number) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: GestureDetector(
      onTap: () => enterNumber(number),
      child: Container(
      height: 60,
      width: 60,
      alignment: Alignment.center,
      decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: Colors.grey.shade200,
          ),
      child: Text(
      number,
      style: const TextStyle(fontSize: 22),
          ),
        ),
      ),
    );
  }
}