import 'package:flutter/material.dart';



class HelloScreen extends StatelessWidget {
  const HelloScreen({super.key});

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
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  Container(
                    width: 330,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.circular(35),
                      boxShadow: [
                        BoxShadow(
                          color:
                              Colors.black.withOpacity(0.08),
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),

                    child: Column(
                      children: [

                      
                        ClipRRect(
                          borderRadius:
                              const BorderRadius.vertical(
                            top: Radius.circular(35),
                          ),
                          child: Image.network(
                            "https://images.unsplash.com/photo-1483985988355-763728e1935b",
                            height: 360,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),

                        
                        Padding(
                          padding:
                              const EdgeInsets.symmetric(
                            horizontal: 25,
                            vertical: 30,
                          ),
                          child: Column(
                            children: [

                      
                              const Text(
                                "Hello",
                                style: TextStyle(
                                  fontSize: 42,
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 20),

                          
                              const Text(
                                "Lorem ipsum dolor sit amet,\nconsectetur adipiscing elit.\nSed non consectetur turpis.\nMorbi eu eleifend lacus.",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.black54,
                                  height: 1.6,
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
                    mainAxisAlignment:
                        MainAxisAlignment.center,
                    children: [

                      buildDot(false),
                      buildDot(true),
                      buildDot(false),
                      buildDot(false),
                    ],
                  ),
                ],
              ),
            ),
        ],
        ),
      ),
    );
  }
  Widget buildDot(bool active) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 7),
      height: 15,
      width: 15,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active
            ? const Color(0xff0A4DFF)
            : Colors.blue.shade100,
      ),
    );
  }
}