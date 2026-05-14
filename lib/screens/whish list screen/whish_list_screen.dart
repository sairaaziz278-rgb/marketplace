

import 'package:flutter/material.dart';



class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      /// BOTTOM NAVIGATION BAR
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [

              /// TITLE
              const Text(
                "Wishlist",
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 25),

              /// RECENTLY VIEWED HEADER
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                children: [

                  const Text(
                    "Recently viewed",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  CircleAvatar(
                    radius: 24,
                    backgroundColor: Colors.blue,
                    child: const Icon(
                      Icons.arrow_forward,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              /// RECENTLY VIEWED AVATARS
              SizedBox(
                height: 90,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [

                    recentItem(
                      "https://images.unsplash.com/photo-1496747611176-843222e1e57c",
                    ),

                    recentItem(
                      "https://images.unsplash.com/photo-1483985988355-763728e1935b",
                    ),

                    recentItem(
                      "https://images.unsplash.com/photo-1515886657613-9f3515b0c78f",
                    ),

                    recentItem(
                      "https://images.unsplash.com/photo-1524504388940-b1c1722653e1",
                    ),

                    recentItem(
                      "https://images.unsplash.com/photo-1529139574466-a303027c1d8b",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              /// PRODUCT LIST
              wishlistItem(
                image:
                    "https://images.unsplash.com/photo-1529139574466-a303027c1d8b",
                price: "\$17,00",
              ),

              const SizedBox(height: 25),

              wishlistItem(
                image:
                    "https://images.unsplash.com/photo-1496747611176-843222e1e57c",
                oldPrice: "\$17,00",
                price: "\$12,00",
                discount: true,
              ),

              const SizedBox(height: 25),

              wishlistItem(
                image:
                    "https://images.unsplash.com/photo-1515886657613-9f3515b0c78f",
                price: "\$27,00",
              ),

              const SizedBox(height: 25),

              wishlistItem(
                image:
                    "https://images.unsplash.com/photo-1483985988355-763728e1935b",
                price: "\$19,00",
              ),

              const SizedBox(height: 25),

              wishlistItem(
                image:
                    "https://images.unsplash.com/photo-1524504388940-b1c1722653e1",
                price: "\$15,00",
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// RECENTLY VIEWED IMAGE
  static Widget recentItem(String image) {
    return Padding(
      padding: const EdgeInsets.only(right: 15),

      child: CircleAvatar(
        radius: 38,
        backgroundColor: Colors.grey.shade200,
        backgroundImage: NetworkImage(image),
      ),
    );
  }

  /// WISHLIST PRODUCT ITEM
  static Widget wishlistItem({
    required String image,
    required String price,
    String? oldPrice,
    bool discount = false,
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
                width: 150,
                height: 150,
                fit: BoxFit.cover,
              ),
            ),

            Positioned(
              left: 10,
              bottom: 10,
              child: CircleAvatar(
                radius: 20,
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

              const SizedBox(height: 18),

              /// PRICE
              Row(
                children: [

                  if (discount)
                    Text(
                      oldPrice!,
                      style: const TextStyle(
                        fontSize: 22,
                        color: Colors.pink,
                        decoration:
                            TextDecoration.lineThrough,
                      ),
                    ),

                  if (discount)
                    const SizedBox(width: 10),

                  Text(
                    price,
                    style: const TextStyle(
                      fontSize: 34,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              /// COLOR & SIZE
              Row(
                children: [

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

                  const SizedBox(width: 12),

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