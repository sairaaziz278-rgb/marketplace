import 'package:flutter/material.dart';



class FlashSaleScreen extends StatelessWidget {
  const FlashSaleScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      /// BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 0,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.blue,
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
            icon: Icon(Icons.grid_view),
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

              /// TOP HEADER
              Stack(
                children: [

                  /// BLUE BACKGROUND SHAPE
                  Positioned(
                    top: -90,
                    right: -60,
                    child: Container(
                      height: 220,
                      width: 220,
                      decoration: const BoxDecoration(
                        color: Color(0xff0A4DFF),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [

                        const SizedBox(height: 10),

                        /// TITLE + ICONS
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [

                            Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: const [

                                Text(
                                  "Flash Sale",
                                  style: TextStyle(
                                    fontSize: 36,
                                    fontWeight:
                                        FontWeight.bold,
                                  ),
                                ),

                                SizedBox(height: 5),

                                Text(
                                  "Choose Your Discount",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),

                            Row(
                              children: [

                                iconBox(Icons.favorite_border),
                                const SizedBox(width: 8),
                                iconBox(Icons.shopping_cart),
                                const SizedBox(width: 8),
                                iconBox(Icons.person_outline),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),

                        /// MONTH FILTER
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment.spaceEvenly,
                          children: [

                            month("JAN"),
                            month("FEB"),

                            selectedMonth("MAR"),

                            month("APR"),
                            month("MAY"),
                            month("JUN"),
                          ],
                        ),

                        const SizedBox(height: 20),

                        /// DISCOUNT TITLE
                        const Text(
                          "20% Discount",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 15),
                      ],
                    ),
                  ),
                ],
              ),

              /// PRODUCT GRID
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics:
                    const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.68,
                children: [

                  productCard(
                    image:
                        "https://images.unsplash.com/photo-1496747611176-843222e1e57c",
                    title:
                        "Lorem ipsum summer shirt for women",
                    price: "\$48.00",
                    discount: "30%",
                  ),

                  productCard(
                    image:
                        "https://images.unsplash.com/photo-1524504388940-b1c1722653e1",
                    title:
                        "Stylish green outfit for women",
                    price: "\$16.99",
                    discount: "40%",
                  ),

                  productCard(
                    image:
                        "https://images.unsplash.com/photo-1483985988355-763728e1935b",
                    title:
                        "Elegant fashion dress modern",
                    price: "\$35.00",
                    discount: "25%",
                  ),

                  productCard(
                    image:
                        "https://images.unsplash.com/photo-1503342217505-b0a15ec3261c",
                    title:
                        "Casual wear trending style",
                    price: "\$22.50",
                    discount: "20%",
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// ICON BOX
  static Widget iconBox(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
          ),
        ],
      ),
      child: Icon(icon, color: Colors.blue),
    );
  }

  /// MONTH
  static Widget month(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.black54,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  /// SELECTED MONTH
  static Widget selectedMonth(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.blue),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.blue,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  /// PRODUCT CARD
  static Widget productCard({
    required String image,
    required String title,
    required String price,
    required String discount,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// IMAGE + DISCOUNT
          Expanded(
            child: Stack(
              children: [

                ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  child: Image.network(
                    image,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.pink,
                      borderRadius:
                          BorderRadius.circular(10),
                    ),
                    child: Text(
                      "-$discount",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
            ),
            child: Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          const SizedBox(height: 5),

          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 5,
            ),
            child: Text(
              price,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}