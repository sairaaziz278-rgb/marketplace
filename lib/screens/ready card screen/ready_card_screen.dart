import 'package:flutter/material.dart';

class ReadyCardScreen extends StatelessWidget {
  const ReadyCardScreen({super.key});

  Widget build(BuildContext context) {
    return Scaffold(
   backgroundColor: Colors.white,

   body: SafeArea(
   child:Center(
   child:Column(
   mainAxisAlignment: MainAxisAlignment.center,
   children: [
      Container(
   width: 320,
   decoration: BoxDecoration(
   color: Colors.white,
   borderRadius:BorderRadius.circular(35),
   boxShadow: [
      BoxShadow(
   color: Colors.black.withOpacity(0.08),
   blurRadius: 15,
   offset: const Offset(0, 8),
    )
    ],
    ),

    child: Column(
    children: [
      ClipRRect(
    borderRadius:const BorderRadius.vertical(
    top: Radius.circular(35),
   ),
    child: Image.network("https://images.unsplash.com/photo-1529139574466-a303027c1d8b",
    height: 350,
    width: double.infinity,
    fit: BoxFit.cover,
   ),
   ),
    Padding(
    padding:const EdgeInsets.all(25),
    child: Column(
    children: [
      const Text(
    "Ready?",
    style: TextStyle(
  ),
  ),
      const SizedBox(height: 15),
      const Text("Lorem ipsum dolor sit amet,\nconsectetur adipiscing elit.",
     textAlign: TextAlign.center,
     style: TextStyle(
     fontSize: 20,
     color: Colors.black54,
     height: 1.5,
  ),
  ),
       const SizedBox(height: 30),
      SizedBox(
      width: 220,
      height: 58,
      child: ElevatedButton(
      style:ElevatedButton.styleFrom(
      backgroundColor: const Color(0xff0A4DFF),
      shape:RoundedRectangleBorder(
      borderRadius:BorderRadius.circular(18),
  ),
  ),
      onPressed: () {},
     child: const Text("Let's Start",
     style: TextStyle(
     fontSize: 24,
     color: Colors.white,
    ),
    ),
    ),
    ),
    ],
    ),
    ),
    ],
    ),
    ),
        const SizedBox(height: 35),
      Row(
     mainAxisAlignment:MainAxisAlignment.center,
     children: [

        buildDot(false),
        buildDot(false),
        buildDot(false),
        buildDot(true),
    ],
    ),
    ],
    ),
    ),
        
    ),
    );
    }
    Widget buildDot(bool active) {
  return Container(
   margin: const EdgeInsets.symmetric(horizontal: 6),
   height: 14,
   width: 14,
   decoration: BoxDecoration(
   shape: BoxShape.circle,
   color: active
     ? const Color(0xff0A4DFF)
     : Colors.blue.shade100,
      ),
    );
  }
}