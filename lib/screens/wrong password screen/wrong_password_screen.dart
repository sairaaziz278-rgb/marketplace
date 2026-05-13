import 'package:flutter/material.dart';

class WrongPasswordScreen extends StatefulWidget {
  const WrongPasswordScreen({super.key});

  @override
  State<WrongPasswordScreen> createState() => _WrongPasswordScreen();
}

class _WrongPasswordScreen extends State<WrongPasswordScreen> {
  final TextEditingController _controller = TextEditingController();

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
      backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=5",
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
       mainAxisAlignment: MainAxisAlignment.center,
       children: List.generate(8, (index) {
       return Container(
       margin: const EdgeInsets.symmetric(horizontal: 6),
       height: 12,
       width: 12,
       decoration: BoxDecoration(
       shape: BoxShape.circle,
       color: index < _controller.text.length? Colors.red: Colors.grey.shade300,
      ),
      );
      }),
      ),
        const SizedBox(height: 25),TextButton(
       onPressed: () {},
       child: const Text(
        "Forgot your password?",
        style: TextStyle(color: Colors.grey),
      ),
      ),
       Opacity(
       opacity: 0,
       child: TextField(
       controller: _controller,
       autofocus: true,
       obscureText: true,
       onChanged: (value) {
        setState(() {});
      },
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