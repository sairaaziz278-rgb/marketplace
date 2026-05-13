import 'package:flutter/material.dart';
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.black54,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.article_outlined),
            label: "",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            label: "",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "",
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 15,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    radius: 28,
                    backgroundImage: NetworkImage(
                      "https://i.pravatar.cc/150?img=12",
                    ),
                  ),

                  const SizedBox(width: 15),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 25,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xff0A4DFF),
                      borderRadius:
                          BorderRadius.circular(30),
                    ),
                    child: const Text(
                      "My Activity",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  const Spacer(),
                  buildTopIcon(Icons.wallet_outlined),
                  const SizedBox(width: 10),
                  Stack(
                    children: [
                      buildTopIcon(Icons.menu),
                      Positioned(
                        right: 5,
                        top: 5,
                        child: Container(
                          height: 10,
                          width: 10,
                          decoration: const BoxDecoration(
                            color: Colors.blue,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 10),
                  buildTopIcon(Icons.settings_outlined),
                ],
              ),
              const SizedBox(height: 30),
              const Text(
                "Hello, Customers!",
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Row(
                  children: [

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: const [

                          Text(
                            "Announcement",
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "Lorem ipsum dolor sit amet, consectetur adipiscing elit.",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.black54,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      height: 55,
                      width: 55,
                      decoration: const BoxDecoration(
                        color: Color(0xff0A4DFF),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_forward,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 35),
              const Text(
                "Recently viewed",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 90,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    buildRecentImage(
                      "https://images.unsplash.com/photo-1496747611176-843222e1e57c",
                    ),
                    buildRecentImage(
                      "https://images.unsplash.com/photo-1483985988355-763728e1935b",
                    ),
                    buildRecentImage(
                      "https://images.unsplash.com/photo-1515886657613-9f3515b0c78f",
                    ),
                    buildRecentImage(
                      "https://images.unsplash.com/photo-1524504388940-b1c1722653e1",
                    ),
                    buildRecentImage(
                      "https://images.unsplash.com/photo-1503342217505-b0a15ec3261c",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 35),
              const Text(
                "My Orders",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [

                  buildOrderButton("To Pay", false),

                  buildOrderButton("To Recieve", true),

                  buildOrderButton("To Review", false),
                ],
              ),

              const SizedBox(height: 40),
              const Text(
                "Stories",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                height: 260,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [

                    buildStoryCard(
                      image:
                          "https://images.unsplash.com/photo-1483985988355-763728e1935b",
                      live: true,
                    ),

                    buildStoryCard(
                      image:
                          "https://images.unsplash.com/photo-1496747611176-843222e1e57c",
                    ),

                    buildStoryCard(
                      image:
                          "https://images.unsplash.com/photo-1524504388940-b1c1722653e1",
                    ),

                    buildStoryCard(
                      image:
                          "https://images.unsplash.com/photo-1503342217505-b0a15ec3261c",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget buildTopIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        shape: BoxShape.circle,
      ),
      child: Icon(
        icon,
        color: Colors.blue,
      ),
    );
  }
  Widget buildRecentImage(String image) {
    return Container(
      margin: const EdgeInsets.only(right: 15),
      child: CircleAvatar(
        radius: 38,
        backgroundImage: NetworkImage(image),
      ),
    );
  }
  Widget buildOrderButton(
    String text,
    bool active,
  ) {
    return Stack(
      children: [

        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 14,
          ),
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius:
                BorderRadius.circular(30),
          ),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 18,
              color: Colors.blue.shade700,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),

        if (active)
          Positioned(
            right: 0,
            top: 0,
            child: Container(
              height: 14,
              width: 14,
              decoration: const BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
              ),
            ),
          ),
      ],
    );
  }
  Widget buildStoryCard({
    required String image,
    bool live = false,
  }) {
    return Container(
      width: 170,
      margin: const EdgeInsets.only(right: 15),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        image: DecorationImage(
          image: NetworkImage(image),
          fit: BoxFit.cover,
        ),
      ),

      child: Stack(
        children: [
          if (live)
            Positioned(
              top: 15,
              left: 15,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.green,
                  borderRadius:
                      BorderRadius.circular(20),
                ),
                child: const Text(
                  "Live",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          Center(
            child: Container(
              height: 55,
              width: 55,
              decoration: BoxDecoration(
                color:
                    Colors.white.withOpacity(0.4),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.play_arrow,
                size: 35,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}