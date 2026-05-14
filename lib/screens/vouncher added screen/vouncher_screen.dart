import 'package:flutter/material.dart';


class VouncherAddedScreen extends StatelessWidget {
  const VouncherAddedScreen({super.key});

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
                    const Text(
                      "Payment",
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 25),

                    /// SHIPPING ADDRESS
                    infoCard(
                      title: "Shipping Address",
                      subtitle:
                          "26, Duong So 2, Thao Dien Ward, An Phu, District 2,\nHo Chi Minh city",
                    ),

                    const SizedBox(height: 18),

                    /// CONTACT INFORMATION
                    infoCard(
                      title: "Contact Information",
                      subtitle:
                          "+84932000000\namandamorgan@example.com",
                    ),

                    const SizedBox(height: 30),

                    /// ITEMS HEADER
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,
                      children: [

                        Row(
                          children: [

                            const Text(
                              "Items",
                              style: TextStyle(
                                fontSize: 38,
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
                                  color: Colors.black,
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),

                        Container(
                          padding:
                              const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.blue,
                              width: 2,
                            ),
                            borderRadius:
                                BorderRadius.circular(
                                    25),
                          ),
                          child: const Text(
                            "Add Voucher",
                            style: TextStyle(
                              color: Colors.blue,
                              fontSize: 18,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    /// PRODUCT 1
                    productItem(
                      image:
                          "https://images.unsplash.com/photo-1496747611176-843222e1e57c",
                      title:
                          "Lorem ipsum dolor sit amet consectetur.",
                      price: "\$17,00",
                    ),

                    const SizedBox(height: 18),

                    /// PRODUCT 2
                    productItem(
                      image:
                          "https://images.unsplash.com/photo-1483985988355-763728e1935b",
                      title:
                          "Lorem ipsum dolor sit amet consectetur.",
                      price: "\$17,00",
                    ),

                    const SizedBox(height: 35),

                    /// SHIPPING OPTIONS
                    const Text(
                      "Shipping Options",
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// STANDARD SHIPPING
                    shippingOption(
                      selected: true,
                      title: "Standard",
                      days: "5-7 days",
                      price: "FREE",
                    ),

                    const SizedBox(height: 15),

                    /// EXPRESS SHIPPING
                    shippingOption(
                      selected: false,
                      title: "Express",
                      days: "1-2 days",
                      price: "\$12,00",
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      "Delivered on or before Thursday, 23 April 2020",
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(height: 35),

                    /// PAYMENT METHOD
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,
                      children: [

                        const Text(
                          "Payment Method",
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight:
                                FontWeight.bold,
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

                    const SizedBox(height: 20),

                    Container(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 25,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius:
                            BorderRadius.circular(
                                20),
                      ),
                      child: const Text(
                        "Card",
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 22,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 120),
                  ],
                ),
              ),
            ),

            /// BOTTOM TOTAL BAR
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

                  const Text(
                    "Total \$34,00",
                    style: TextStyle(
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Container(
                    width: 160,
                    height: 65,

                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius:
                          BorderRadius.circular(18),
                    ),

                    child: const Center(
                      child: Text(
                        "Pay",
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

  /// INFO CARD
  static Widget infoCard({
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),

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
              children: [

                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 18,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),

          CircleAvatar(
            radius: 24,
            backgroundColor: Colors.blue,
            child: const Icon(
              Icons.edit,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  /// PRODUCT ITEM
  static Widget productItem({
    required String image,
    required String title,
    required String price,
  }) {
    return Row(
      children: [

        /// IMAGE
        Stack(
          children: [

            CircleAvatar(
              radius: 38,
              backgroundImage:
                  NetworkImage(image),
            ),

            Positioned(
              right: 0,
              top: 0,
              child: CircleAvatar(
                radius: 12,
                backgroundColor:
                    Colors.blue.shade50,
                child: const Text(
                  "1",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight:
                        FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ],
        ),

        const SizedBox(width: 15),

        /// TITLE
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              height: 1.4,
            ),
          ),
        ),

        const SizedBox(width: 10),

        /// PRICE
        Text(
          price,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  /// SHIPPING OPTION
  static Widget shippingOption({
    required bool selected,
    required String title,
    required String days,
    required String price,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: selected
            ? Colors.blue.shade50
            : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Row(
        children: [

          CircleAvatar(
            radius: 16,
            backgroundColor: selected
                ? Colors.blue
                : Colors.grey.shade300,
            child: selected
                ? const Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 18,
                  )
                : null,
          ),

          const SizedBox(width: 15),

          Text(
            title,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(width: 15),

          Container(
            padding:
                const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius:
                  BorderRadius.circular(10),
            ),
            child: Text(
              days,
              style: const TextStyle(
                color: Colors.blue,
                fontSize: 18,
              ),
            ),
          ),

          const Spacer(),

          Text(
            price,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}