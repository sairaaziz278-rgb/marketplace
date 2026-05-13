import 'package:flutter/material.dart';


class PasswordtypingScreen extends StatefulWidget {
  const PasswordtypingScreen({super.key});

  @override
  State<PasswordtypingScreen> createState() => _PasswordtypingScreenState();
}

class _PasswordtypingScreenState extends State<PasswordtypingScreen> {
  final TextEditingController _controller = TextEditingController();
  final int maxLength = 8;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
      child: Stack(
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
      backgroundImage:
            NetworkImage("https://i.pravatar.cc/150?img=5"),
                  ),
            const SizedBox(height: 20),
            const Text(
                    "Hello, Customer!!",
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
       mainAxisAlignment: MainAxisAlignment.center,
       children: List.generate(maxLength, (index) {
                      bool isFilled = index < _controller.text.length;

                      return Container(
       margin: const EdgeInsets.symmetric(horizontal: 6),
       height: 12,
       width: 12,
       decoration: BoxDecoration(
       shape: BoxShape.circle,
       color: isFilled
          ? const Color(0xFF2563EB) // BLUE DOT
          : Colors.grey.shade300,  // EMPTY DOT
         ),
       );
     }
   ),
 ),
            const SizedBox(height: 30),
            Opacity(
      opacity: 0,
      child: TextField(
      controller: _controller,
      autofocus: true,
      obscureText: true,
      maxLength: maxLength,
      onChanged: (value) {
             setState(() {});
                      },
      decoration: const InputDecoration(
      border: InputBorder.none,
      counterText: "",
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
        ),
      ),
    );
  }
}