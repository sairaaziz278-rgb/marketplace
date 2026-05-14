import 'package:flutter/material.dart';



class CartEmptyShownFromWishlistScreen extends StatelessWidget {
  const CartEmptyShownFromWishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      /// BOTTOM NAVIGATION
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
                            "0",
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

                    /// SHIPPING ADDRESS CARD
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
                                    fontSize: 28,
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

                    const SizedBox(height: 60),

                    /// EMPTY CART ICON
                    Center(
                      child: Container(
                        height: 220,
                        width: 220,

                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black
                                  .withOpacity(0.08),
                              blurRadius: 15,
                            ),
                          ],
                        ),

                        child: const Center(
                          child: Icon(
                            Icons.shopping_bag,
                            size: 90,
                            color: Colors.blue,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 70),

                    /// WISHLIST TITLE
                    const Text(
                      "From Your Wishlist",
                      style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 25),

                    /// PRODUCT 1
                    wishlistItem(
                      image:
                          "https://images.unsplash.com/photo-1496747611176-843222e1e57c",
                      title:
                          "Lorem ipsum dolor sit amet consectetur.",
                      price: "\$17,00",
                    ),

                    const SizedBox(height: 20),

                    /// PRODUCT 2
                    wishlistItem(
                      image:
                          "https://images.unsplash.com/photo-1483985988355-763728e1935b",
                      title:
                          "Lorem ipsum dolor sit amet consectetur.",
                      price: "\$17,00",
                    ),
                  ],
                ),
              ),
            ),

            /// BOTTOM TOTAL SECTION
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
                          text: "\$0,00",
                          style: TextStyle(
                            color: Colors.black87,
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
                      color: Colors.grey.shade100,
                      borderRadius:
                          BorderRadius.circular(20),
                    ),

                    child: const Center(
                      child: Text(
                        "Checkout",
                        style: TextStyle(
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

  /// WISHLIST PRODUCT ITEM
  static Widget wishlistItem({
    required String image,
    required String title,
    required String price,
  }) {
    return Row(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [

        /// PRODUCT IMAGE
        Stack(
          children: [

            ClipRRect(
              borderRadius:
                  BorderRadius.circular(18),
              child: Image.network(
                image,
                height: 120,
                width: 120,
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

        /// PRODUCT DETAILS
        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [

              Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  height: 1.4,
                ),
              ),

              const SizedBox(height: 15),

              Text(
                price,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Row(
                children: [

                  /// COLOR
                  Container(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 22,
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

                  const SizedBox(width: 15),

                  /// SIZE
                  Container(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 22,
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

                  /// ADD TO CART ICON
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