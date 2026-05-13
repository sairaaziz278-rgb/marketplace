import 'package:flutter/material.dart';


class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      /// BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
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
          padding: const EdgeInsets.all(18),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// TOP BAR
              Row(
                children: [

                  const CircleAvatar(
                    radius: 22,
                    backgroundImage: NetworkImage(
                      "https://i.pravatar.cc/150?img=12",
                    ),
                  ),

                  const SizedBox(width: 10),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius:
                          BorderRadius.circular(30),
                    ),
                    child: const Text(
                      "My Activity",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                      ),
                    ),
                  ),

                  const Spacer(),

                  buildTopIcon(Icons.wallet_outlined),
                  const SizedBox(width: 10),
                  buildTopIcon(Icons.notifications_none),
                  const SizedBox(width: 10),
                  buildTopIcon(Icons.settings_outlined),
                ],
              ),

              const SizedBox(height: 25),
              const Text(
                "Hello, Customers!",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius:
                      BorderRadius.circular(20),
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
                              fontSize: 22,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 8),

                          Text(
                            "Lorem ipsum dolor sit amet.",
                            style: TextStyle(
                              color: Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(
                      height: 45,
                      width: 45,
                      decoration: const BoxDecoration(
                        color: Colors.blue,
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

              const SizedBox(height: 30),
              sectionTitle("Recently viewed"),
              const SizedBox(height: 15),
              SizedBox(
                height: 75,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    recentAvatar(
                      "https://images.unsplash.com/photo-1496747611176-843222e1e57c",
                    ),
                    recentAvatar(
                      "https://images.unsplash.com/photo-1524504388940-b1c1722653e1",
                    ),
                    recentAvatar(
                      "https://images.unsplash.com/photo-1483985988355-763728e1935b",
                    ),
                    recentAvatar(
                      "https://images.unsplash.com/photo-1503342217505-b0a15ec3261c",
                    ),
                    recentAvatar(
                      "https://images.unsplash.com/photo-1515886657613-9f3515b0c78f",
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),
              sectionTitle("My Orders"),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [
                  orderButton("To Pay"),
                  orderButton("To Receive"),
                  orderButton("To Review"),
                ],
              ),
              const SizedBox(height: 30),
              sectionTitle("Stories"),
              const SizedBox(height: 15),
              SizedBox(
                height: 220,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    storyCard(
                      "https://images.unsplash.com/photo-1483985988355-763728e1935b",
                    ),
                    storyCard(
                      "https://images.unsplash.com/photo-1496747611176-843222e1e57c",
                    ),
                    storyCard(
                      "https://images.unsplash.com/photo-1524504388940-b1c1722653e1",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
              buildSectionHeader("New Items"),
              const SizedBox(height: 15),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics:
                    const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.65,
                children: [
                  productCard(
                    image:
                        "https://images.unsplash.com/photo-1515886657613-9f3515b0c78f",
                    title: "Lorem ipsum",
                    price: "\$43.00",
                  ),
                  productCard(
                    image:
                        "https://images.unsplash.com/photo-1524504388940-b1c1722653e1",
                    title: "Fashion Dress",
                    price: "\$24.99",
                  ),
                ],
              ),
              const SizedBox(height: 30),
              buildSectionHeader("Most Popular"),
              const SizedBox(height: 15),
              SizedBox(
                height: 170,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    smallProduct(
                      "https://images.unsplash.com/photo-1496747611176-843222e1e57c",
                      "\$120",
                    ),
                    smallProduct(
                      "https://images.unsplash.com/photo-1515886657613-9f3515b0c78f",
                      "\$99",
                    ),
                    smallProduct(
                      "https://images.unsplash.com/photo-1524504388940-b1c1722653e1",
                      "\$75",
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              buildSectionHeader("Categories"),
              const SizedBox(height: 15),
              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics:
                    const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1,
                children: [
                  categoryCard(
                    "https://images.unsplash.com/photo-1483985988355-763728e1935b",
                    "Clothing",
                  ),
                  categoryCard(
                    "https://images.unsplash.com/photo-1524504388940-b1c1722653e1",
                    "Shoes",
                  ),
                  categoryCard(
                    "https://images.unsplash.com/photo-1515886657613-9f3515b0c78f",
                    "Bags",
                  ),
                  categoryCard(
                    "https://images.unsplash.com/photo-1496747611176-843222e1e57c",
                    "Beauty",
                  ),
                  categoryCard(
                    "https://images.unsplash.com/photo-1503342217505-b0a15ec3261c",
                    "Lifestyle",
                  ),
                  categoryCard(
                    "https://images.unsplash.com/photo-1487412720507-e7ab37603c6f",
                    "Fashion",
                  ),
                ],
              ),
              const SizedBox(height: 30),
              buildSectionHeader("Just For You"),
              const SizedBox(height: 15),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics:
                    const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.65,

                children: [

                  productCard(
                    image:
                        "https://images.unsplash.com/photo-1496747611176-843222e1e57c",
                    title: "Stylish Girl",
                    price: "\$30.00",
                  ),
                  productCard(
                    image:
                        "https://images.unsplash.com/photo-1524504388940-b1c1722653e1",
                    title: "Summer Dress",
                    price: "\$17.99",
                  ),
                  productCard(
                    image:
                        "https://images.unsplash.com/photo-1515886657613-9f3515b0c78f",
                    title: "Pink Fashion",
                    price: "\$43.00",
                  ),
                  productCard(
                    image:
                        "https://images.unsplash.com/photo-1503342217505-b0a15ec3261c",
                    title: "Casual Wear",
                    price: "\$79.88",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  Widget buildTopIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(10),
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
  Widget sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 30,
        fontWeight: FontWeight.bold,
      ),
    );
  }
  Widget buildSectionHeader(String title) {
    return Row(
      mainAxisAlignment:
          MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        Row(
          children: const [
            Text(
              "See All",
              style: TextStyle(
                color: Colors.black54,
              ),
            ),
            SizedBox(width: 5),
            CircleAvatar(
              radius: 12,
              backgroundColor: Colors.blue,
              child: Icon(
                Icons.arrow_forward,
                color: Colors.white,
                size: 15,
              ),
            ),
          ],
        ),
      ],
    );
  }
  Widget recentAvatar(String image) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      child: CircleAvatar(
        radius: 34,
        backgroundImage: NetworkImage(image),
      ),
    );
  }
  Widget orderButton(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: Colors.blue.shade700,
          fontSize: 16,
        ),
      ),
    );
  }
  Widget storyCard(String image) {
    return Container(
      width: 150,
      margin: const EdgeInsets.only(right: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        image: DecorationImage(
          image: NetworkImage(image),
          fit: BoxFit.cover,
        ),
      ),
      child: Center(
        child: Container(
          height: 55,
          width: 55,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.4),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.play_arrow,
            size: 35,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
  Widget productCard({
    required String image,
    required String title,
    required String price,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius:
                  BorderRadius.circular(20),
              child: Image.network(
                image,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            price,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
  Widget smallProduct(
    String image,
    String price,
  ) {
    return Container(
      width: 120,
      margin: const EdgeInsets.only(right: 15),
      child: Column(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius:
                  BorderRadius.circular(20),
              child: Image.network(
                image,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            price,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
  Widget categoryCard(
    String image,
    String title,
  ) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        image: DecorationImage(
          image: NetworkImage(image),
          fit: BoxFit.cover,
        ),
      ),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.5),
            borderRadius:
                const BorderRadius.vertical(
              bottom: Radius.circular(18),
            ),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}