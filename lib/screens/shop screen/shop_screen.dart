import 'package:flutter/material.dart';



class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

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
            icon: Icon(Icons.chat_bubble_outline),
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
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// TOP BAR
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [

                  const Text(
                    "Shop",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Row(
                    children: [

                      Text(
                        "Search",
                        style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(width: 15),

                      const Icon(
                        Icons.qr_code_scanner,
                        color: Colors.blue,
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),

              /// BIG SALE BANNER
              Container(
                height: 150,
                width: double.infinity,

                decoration: BoxDecoration(
                  borderRadius:
                      BorderRadius.circular(20),
                  image: const DecorationImage(
                    image: NetworkImage(
                      "https://images.unsplash.com/photo-1524504388940-b1c1722653e1",
                    ),
                    fit: BoxFit.cover,
                  ),
                ),

                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.circular(20),
                    gradient: LinearGradient(
                      colors: [
                        Colors.orange.withOpacity(0.8),
                        Colors.orange.withOpacity(0.2),
                      ],
                    ),
                  ),

                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: const [

                      Text(
                        "Big Sale",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 34,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 5),

                      Text(
                        "Up To 50% Off",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 15),

              /// SLIDER DOTS
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [

                  buildDot(true),
                  buildDot(false),
                  buildDot(false),
                  buildDot(false),
                ],
              ),

              const SizedBox(height: 30),

              /// CATEGORIES HEADER
              buildHeader("Categories"),

              const SizedBox(height: 15),

              /// CATEGORIES GRID
              GridView.count(
                crossAxisCount: 4,
                shrinkWrap: true,
                physics:
                    const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.75,

                children: [

                  categoryItem(
                    image:
                        "https://images.unsplash.com/photo-1483985988355-763728e1935b",
                    title: "Clothing",
                  ),

                  categoryItem(
                    image:
                        "https://images.unsplash.com/photo-1503342217505-b0a15ec3261c",
                    title: "Shoes",
                  ),

                  categoryItem(
                    image:
                        "https://images.unsplash.com/photo-1515886657613-9f3515b0c78f",
                    title: "Bags",
                  ),

                  categoryItem(
                    image:
                        "https://images.unsplash.com/photo-1524504388940-b1c1722653e1",
                    title: "Lifestyle",
                  ),

                  categoryItem(
                    image:
                        "https://images.unsplash.com/photo-1496747611176-843222e1e57c",
                    title: "Style",
                  ),

                  categoryItem(
                    image:
                        "https://images.unsplash.com/photo-1487412720507-e7ab37603c6f",
                    title: "Lingerie",
                  ),

                  categoryItem(
                    image:
                        "https://images.unsplash.com/photo-1517841905240-472988babdf9",
                    title: "Watch",
                  ),

                  categoryItem(
                    image:
                        "https://images.unsplash.com/photo-1521572267360-ee0c2909d518",
                    title: "Hoodies",
                  ),
                ],
              ),

              const SizedBox(height: 30),

              /// TOP PRODUCTS
              const Text(
                "Top Products",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                height: 80,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [

                    topProduct(
                      "https://images.unsplash.com/photo-1496747611176-843222e1e57c",
                    ),

                    topProduct(
                      "https://images.unsplash.com/photo-1524504388940-b1c1722653e1",
                    ),

                    topProduct(
                      "https://images.unsplash.com/photo-1515886657613-9f3515b0c78f",
                    ),

                    topProduct(
                      "https://images.unsplash.com/photo-1503342217505-b0a15ec3261c",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              /// NEW ITEMS
              buildHeader("New Items"),

              const SizedBox(height: 15),

              SizedBox(
                height: 240,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [

                    newItemCard(
                      image:
                          "https://images.unsplash.com/photo-1542291026-7eec264c27ff",
                      title: "Blue Shoes",
                      price: "\$47.00",
                    ),

                    newItemCard(
                      image:
                          "https://images.unsplash.com/photo-1543163521-1bf539c55dd2",
                      title: "White Sneakers",
                      price: "\$32.00",
                    ),

                    newItemCard(
                      image:
                          "https://images.unsplash.com/photo-1525966222134-fcfa99b8ae77",
                      title: "Running Shoes",
                      price: "\$28.00",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              /// FLASH SALE
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: const [

                  Text(
                    "Flash Sale",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    "00 : 36 : 58",
                    style: TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                physics:
                    const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,

                children: [

                  flashItem(
                    "https://images.unsplash.com/photo-1496747611176-843222e1e57c",
                  ),

                  flashItem(
                    "https://images.unsplash.com/photo-1515886657613-9f3515b0c78f",
                  ),

                  flashItem(
                    "https://images.unsplash.com/photo-1524504388940-b1c1722653e1",
                  ),

                  flashItem(
                    "https://images.unsplash.com/photo-1483985988355-763728e1935b",
                  ),

                  flashItem(
                    "https://images.unsplash.com/photo-1503342217505-b0a15ec3261c",
                  ),

                  flashItem(
                    "https://images.unsplash.com/photo-1487412720507-e7ab37603c6f",
                  ),
                ],
              ),

              const SizedBox(height: 30),

              /// JUST FOR YOU
              buildHeader("Just For You"),

              const SizedBox(height: 15),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics:
                    const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.7,

                children: [

                  productCard(
                    image:
                        "https://images.unsplash.com/photo-1496747611176-843222e1e57c",
                    title: "Fashion Glasses",
                    price: "\$30.00",
                  ),

                  productCard(
                    image:
                        "https://images.unsplash.com/photo-1524504388940-b1c1722653e1",
                    title: "Summer Outfit",
                    price: "\$17.99",
                  ),

                  productCard(
                    image:
                        "https://images.unsplash.com/photo-1515886657613-9f3515b0c78f",
                    title: "Pink Style",
                    price: "\$43.00",
                  ),

                  productCard(
                    image:
                        "https://images.unsplash.com/photo-1503342217505-b0a15ec3261c",
                    title: "Casual Look",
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

  /// HEADER
  Widget buildHeader(String title) {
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

            Text("See All"),

            SizedBox(width: 5),

            CircleAvatar(
              radius: 10,
              backgroundColor: Colors.blue,
              child: Icon(
                Icons.arrow_forward,
                color: Colors.white,
                size: 14,
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// DOT
  Widget buildDot(bool active) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 4,
      ),
      height: 8,
      width: active ? 22 : 8,
      decoration: BoxDecoration(
        color: active
            ? Colors.blue
            : Colors.grey.shade300,
        borderRadius:
            BorderRadius.circular(10),
      ),
    );
  }

  /// CATEGORY ITEM
  Widget categoryItem({
    required String image,
    required String title,
  }) {
    return Column(
      children: [

        Expanded(
          child: ClipRRect(
            borderRadius:
                BorderRadius.circular(15),
            child: Image.network(
              image,
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
        ),

        const SizedBox(height: 5),

        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  /// TOP PRODUCT
  Widget topProduct(String image) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      child: CircleAvatar(
        radius: 32,
        backgroundImage: NetworkImage(image),
      ),
    );
  }

  /// NEW ITEM CARD
  Widget newItemCard({
    required String image,
    required String title,
    required String price,
  }) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 15),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [

          Expanded(
            child: ClipRRect(
              borderRadius:
                  BorderRadius.circular(18),
              child: Image.network(
                image,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
          ),

          const SizedBox(height: 10),

          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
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

  /// FLASH ITEM
  Widget flashItem(String image) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(15),
      child: Image.network(
        image,
        fit: BoxFit.cover,
      ),
    );
  }

  /// PRODUCT CARD
  Widget productCard({
    required String image,
    required String title,
    required String price,
  }) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [

        Expanded(
          child: ClipRRect(
            borderRadius:
                BorderRadius.circular(18),
            child: Image.network(
              image,
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),
        ),

        const SizedBox(height: 10),

        Text(
          title,
          style: const TextStyle(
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
    );
  }
}