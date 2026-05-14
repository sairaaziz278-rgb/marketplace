import 'package:flutter/material.dart';


class AddVoucherScreen extends StatelessWidget {
  const AddVoucherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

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
        child: Stack(
          children: [

            /// BACKGROUND CONTENT
            SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [

                  const SizedBox(height: 10),

                  /// HEADER
                  const Text(
                    "Payment",
                    style: TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 25),

                  /// PAYMENT CARDS
                  paymentCard(
                    title: "Shipping Address",
                    subtitle:
                        "Lorem ipsum dolor sit amet consectetur adipiscing elit",
                  ),

                  const SizedBox(height: 15),

                  paymentCard(
                    title: "Additional Address",
                    subtitle:
                        "Lorem ipsum dolor sit amet consectetur adipiscing elit",
                  ),

                  const SizedBox(height: 25),

                  /// ITEMS HEADER
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [

                      const Text(
                        "Items 3",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      Container(
                        padding:
                            const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.blue,
                          ),
                          borderRadius:
                              BorderRadius.circular(
                                  20),
                        ),
                        child: const Text(
                          "Add Voucher",
                          style: TextStyle(
                            color: Colors.blue,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  /// PRODUCT ITEM
                  productItem(),

                  const SizedBox(height: 120),
                ],
              ),
            ),

            /// BOTTOM SHEET
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.vertical(
                    top: Radius.circular(35),
                  ),
                ),

                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [

                    /// TITLE
                    const Text(
                      "Active Vouchers",
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 25),

                    /// VOUCHER 1
                    voucherCard(
                      title: "First Purchase",
                      subtitle:
                          "5% off for your next order",
                      date: "Valid Until 5.16.20",
                      icon: Icons.shopping_bag,
                    ),

                    const SizedBox(height: 20),

                    /// VOUCHER 2
                    voucherCard(
                      title:
                          "Gift From Customer Care",
                      subtitle:
                          "15% off your next purchase",
                      date: "Valid Until 6.20.20",
                      icon: Icons.card_giftcard,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// PAYMENT CARD
  static Widget paymentCard({
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.pink.shade50,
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
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.grey.shade700,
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
    );
  }

  /// PRODUCT ITEM
  static Widget productItem() {
    return Row(
      children: [

        Container(
          height: 90,
          width: 90,
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius:
                BorderRadius.circular(18),
          ),
        ),

        const SizedBox(width: 15),

        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: const [

              Text(
                "Lorem ipsum dolor",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 5),

              Text(
                "Fashion Product",
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),

        const Text(
          "\$24.00",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  /// VOUCHER CARD
  static Widget voucherCard({
    required String title,
    required String subtitle,
    required String date,
    required IconData icon,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.blue,
          width: 1.5,
        ),
        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        children: [

          /// TOP
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 12,
            ),

            child: Row(
              mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,
              children: [

                const Text(
                  "Voucher",
                  style: TextStyle(
                    color: Colors.blue,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Container(
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.pink.shade50,
                    borderRadius:
                        BorderRadius.circular(
                            10),
                  ),
                  child: Text(
                    date,
                    style: const TextStyle(
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// DOTTED LINE
          Container(
            height: 1,
            color: Colors.blue.shade200,
          ),

          /// BOTTOM CONTENT
          Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              children: [

                Icon(
                  icon,
                  color: Colors.blue,
                  size: 30,
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [

                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),

                ElevatedButton(
                  style:
                      ElevatedButton.styleFrom(
                    backgroundColor:
                        Colors.blue,
                    shape:
                        RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(
                              12),
                    ),
                  ),
                  onPressed: () {},
                  child: const Padding(
                    padding:
                        EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 10,
                    ),
                    child: Text(
                      "Apply",
                      style: TextStyle(
                        fontSize: 18,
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
    );
  }
}