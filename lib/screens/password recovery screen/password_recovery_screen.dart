import 'package:flutter/material.dart';


class PasswordRecoveryScreen extends StatefulWidget {
  const PasswordRecoveryScreen({super.key});

  @override
  State<PasswordRecoveryScreen> createState() => _PasswordRecoveryScreenState();
}
class _PasswordRecoveryScreenState
    extends State<PasswordRecoveryScreen> {

  String selectedOption = "SMS";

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
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: SingleChildScrollView(
        child: Column(
        children: [
        const SizedBox(height: 140),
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
              "How you would like to restore\nyour password?",
            textAlign: TextAlign.center,
            style: TextStyle(
            fontSize: 18,
             color: Colors.black54,
            ),
           ),
            const SizedBox(height: 40),
            buildOptionCard(
            title: "SMS",
            isSelected: selectedOption == "SMS",
            activeColor: Colors.blue.shade100,
            checkColor: Colors.blue,
            onTap: () {
            setState(() {selectedOption = "SMS";  
            }
          );
        },
            ),
          const SizedBox(height: 18),
            buildOptionCard(
          title: "Email",
          isSelected: selectedOption == "Email",
          activeColor: Colors.pink.shade100,
          checkColor: Colors.pink,
          onTap: () {
            setState(() { selectedOption = "Email";
           }
         );
             },
           ),
          const Spacer(),
          SizedBox(
          width: double.infinity,
          height: 60,
          child: ElevatedButton(
          style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xff0A4DFF),
          shape: RoundedRectangleBorder(
          borderRadius:BorderRadius.circular(18),
            ),
           ),
           onPressed: () {},
           child: const Text(
                 "Next",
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
                  ],
                ),
      ),
            ),
        ],
        ),
      ),
    );
  }
  Widget buildOptionCard({
    required String title,
    required bool isSelected,
    required Color activeColor,
    required Color checkColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
      height: 65,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
      color: activeColor.withOpacity(0.25),
      borderRadius: BorderRadius.circular(18),
        ),
      child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
           Text(
      title,
      style: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.w600,
      color: isSelected
           ? checkColor: Colors.black87,
              ),
            ),
            Container(
      height: 28,
      width: 28,
      decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: isSelected
           ? checkColor: Colors.white,
              ),
      child: isSelected
           ? const Icon( Icons.check,
      color: Colors.white,
      size: 18,
             )
        : null,
            ),
          ],
        ),
      ),
    );
  }
}