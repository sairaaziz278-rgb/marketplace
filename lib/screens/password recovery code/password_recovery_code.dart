import 'package:flutter/material.dart';


class PasswordRecoveryCode extends StatefulWidget {
  const PasswordRecoveryCode({super.key});

  @override
  State<PasswordRecoveryCode> createState() => _PasswordRecoveryCodeState();
}

class _PasswordRecoveryCodeState extends State<PasswordRecoveryCode> {
  final TextEditingController otpController = TextEditingController();

  final int totalDots = 4;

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
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                children: [

                  const SizedBox(height: 140),

                  /// PROFILE IMAGE
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                    ),
                    child: const CircleAvatar(
                      radius: 45,
                      backgroundImage: NetworkImage(
                        "https://i.pravatar.cc/150?img=5",
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),
                  const Text(
                    "Password Recovery",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),
                  const Text(
                    "Enter 4-digits code we sent you\non your phone number",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 20),
                  const Text(
                    "+98*******00",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 35),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      totalDots,
                      (index) {
                        bool filled =
                            index < otpController.text.length;

                        return Container(
                          margin:
                              const EdgeInsets.symmetric(horizontal: 8),
                          height: 18,
                          width: 18,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: filled
                                ? Colors.pink
                                : Colors.purple.shade100,
                          ),
                        );
                      },
                    ),
                  ),

                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(18),
                        ),
                      ),
                      onPressed: () {},
                      child: const Text(
                        "Send Again",
                        style: TextStyle(
                          fontSize: 24,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      "Cancel",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black54,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                  Opacity(
                    opacity: 0,
                    child: TextField(
                      controller: otpController,
                      autofocus: true,
                      keyboardType: TextInputType.number,
                      maxLength: totalDots,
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