import 'package:flutter/material.dart';



class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      /// BOTTOM NAVIGATION BAR
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3,
        type: BottomNavigationBarType.fixed,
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
        child: Column(
          children: [

            /// MAIN CONTENT
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    /// TITLE
                    Row(
                      children: [

                        const Text(
                          "Cart",
                          style: TextStyle(
                            fontSize: 42,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(width: 10),

                        CircleAvatar(
                          radius: 18,
                          backgroundColor:
                              Colors.blue.shade50,
                          child: const Text(
                            "2",
                            style: TextStyle(
                              fontWeight:
                                  FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    /// SHIPPING ADDRESS
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius:
                            BorderRadius.circular(
                                20),
                      ),

                      child: Row(
                        children: [

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,
                              children: const [

                                Text(
                                  "Shipping Address",
                                  style: TextStyle(
                                    fontSize: 26,
                                    fontWeight:
                                        FontWeight
                                            .bold,
                                  ),
                                ),

                                SizedBox(height: 10),

                                Text(
                                  "26, Duong So 2, Thao Dien Ward, An Phu, District 2,\nHo Chi Minh city",
                                  style: TextStyle(
                                    fontSize: 16,
                                    height: 1.5,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          CircleAvatar(
                            radius: 24,
                            backgroundColor:
                                Colors.blue,
                            child: const Icon(
                              Icons.edit,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    /// CART PRODUCTS
                    cartItem(
                      image:
                          "https://images.unsplash.com/photo-1483985988355-763728e1935b",
                    ),

                    const SizedBox(height: 25),

                    cartItem(
                      image:
                          "https://images.unsplash.com/photo-1524504388940-b1c1722653e1",
                    ),

                    const SizedBox(height: 35),

                    /// WISHLIST TITLE
                    const Text(
                      "From Your Wishlist",
                      style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 25),

                    /// WISHLIST PRODUCTS
                    wishlistItem(
                      image:
                          "https://images.unsplash.com/photo-1496747611176-843222e1e57c",
                    ),

                    const SizedBox(height: 20),

                    wishlistItem(
                      image:
                          "https://images.unsplash.com/photo-1515886657613-9f3515b0c78f",
                    ),

                    const SizedBox(height: 120),
                  ],
                ),
              ),
            ),

            /// BOTTOM BAR
            Container(
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color:
                        Colors.black.withOpacity(0.08),
                    blurRadius: 10,
                  ),
                ],
              ),

              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [

                  RichText(
                    text: const TextSpan(
                      children: [

                        TextSpan(
                          text: "Total ",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 38,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        TextSpan(
                          text: "\$34,00",
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 30,
                          ),
                        ),
                      ],
                    ),
                  ),

                  Container(
                    width: 220,
                    height: 70,

                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius:
                          BorderRadius.circular(20),
                    ),

                    child: const Center(
                      child: Text(
                        "Checkout",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight:
                              FontWeight.w500,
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
    );
  }

  /// CART ITEM
  static Widget cartItem({
    required String image,
  }) {
    return Row(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [

        /// IMAGE
        Stack(
          children: [

            ClipRRect(
              borderRadius:
                  BorderRadius.circular(18),
              child: Image.network(
                image,
                width: 140,
                height: 140,
                fit: BoxFit.cover,
              ),
            ),

            Positioned(
              left: 10,
              bottom: 10,
              child: CircleAvatar(
                radius: 18,
                backgroundColor:
                    Colors.white.withOpacity(0.9),
                child: const Icon(
                  Icons.delete_outline,
                  color: Colors.pink,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(width: 18),

        /// DETAILS
        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [

              const Text(
                "Lorem ipsum dolor sit amet consectetur.",
                style: TextStyle(
                  fontSize: 22,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Pink, Size M",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 18),

              Row(
                children: [

                  const Text(
                    "\$17,00",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const Spacer(),

                  quantityButton(Icons.remove),

                  Container(
                    margin:
                        const EdgeInsets.symmetric(
                      horizontal: 10,
                    ),
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius:
                          BorderRadius.circular(
                              12),
                    ),
                    child: const Text(
                      "1",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),

                  quantityButton(Icons.add),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// QUANTITY BUTTON
  static Widget quantityButton(IconData icon) {
    return Container(
      height: 45,
      width: 45,

      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.blue,
          width: 2,
        ),
        shape: BoxShape.circle,
      ),

      child: Icon(
        icon,
        color: Colors.blue,
      ),
    );
  }

  /// WISHLIST ITEM
  static Widget wishlistItem({
    required String image,
  }) {
    return Row(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [

        /// IMAGE
        Stack(
          children: [

            ClipRRect(
              borderRadius:
                  BorderRadius.circular(18),
              child: Image.network(
                image,
                width: 140,
                height: 140,
                fit: BoxFit.cover,
              ),
            ),

            Positioned(
              left: 10,
              bottom: 10,
              child: CircleAvatar(
                radius: 18,
                backgroundColor:
                    Colors.white.withOpacity(0.9),
                child: const Icon(
                  Icons.delete_outline,
                  color: Colors.pink,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(width: 18),

        /// DETAILS
        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [

              const Text(
                "Lorem ipsum dolor sit amet consectetur.",
                style: TextStyle(
                  fontSize: 22,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 15),

              const Text(
                "\$17,00",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Row(
                children: [

                  /// COLOR
                  Container(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius:
                          BorderRadius.circular(
                              12),
                    ),
                    child: const Text(
                      "Pink",
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  /// SIZE
                  Container(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius:
                          BorderRadius.circular(
                              12),
                    ),
                    child: const Text(
                      "M",
                      style: TextStyle(
                        fontSize: 18,
                      ),
                    ),
                  ),

                  const Spacer(),

                  const Icon(
                    Icons.add_shopping_cart,
                    color: Colors.blue,
                    size: 34,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}