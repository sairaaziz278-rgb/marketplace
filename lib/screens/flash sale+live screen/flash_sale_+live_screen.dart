import 'package:flutter/material.dart';
class FlashSaleliveScreen extends StatelessWidget {
  const FlashSaleliveScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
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
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Positioned(
                    top: -80,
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
                  Positioned(
                    top: -10,
                    left: -20,
                    child: Container(
                      height: 160,
                      width: 160,
                      decoration: BoxDecoration(
                        color:
                            Colors.blue.withOpacity(0.1),
                        borderRadius:
                            BorderRadius.circular(80),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [

                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,
                              children: const [
                                Text(
                                  "Flash Sale",
                                  style: TextStyle(
                                    fontSize: 38,
                                    fontWeight:
                                        FontWeight
                                            .bold,
                                  ),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  "Choose Your Product",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color:
                                        Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                const Icon(
                                  Icons
                                      .access_time,
                                  color: Colors
                                      .white,
                                ),
                                const SizedBox(
                                    width: 8),
                                timerBox("00"),
                                const SizedBox(
                                    width: 5),
                                timerBox("36"),
                                const SizedBox(
                                    width: 5),
                                timerBox("58"),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 25),
                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .spaceAround,
                          children: [

                            Text("All"),
                            Text("10%"),
                            Container(
                              padding:
                                  const EdgeInsets
                                      .symmetric(
                                horizontal: 18,
                                vertical: 10,
                              ),
                              decoration:
                                  BoxDecoration(
                                borderRadius:
                                    BorderRadius
                                        .circular(
                                            25),
                                border: Border.all(
                                  color:
                                      Colors.blue,
                                  width: 2,
                                ),
                              ),
                              child: const Text(
                                "20%",
                                style: TextStyle(
                                  color:
                                      Colors.blue,
                                  fontWeight:
                                      FontWeight
                                          .bold,
                                ),
                              ),
                            ),

                          Text("30%"),
                          Text("40%"),
                          Text("50%"),
                          ],
                        ),

                        const SizedBox(height: 25),
                        SizedBox(
                          height: 120,
                          child: ListView(
                            scrollDirection:
                                Axis.horizontal,
                            children: [

                              topImage(
                                "https://images.unsplash.com/photo-1496747611176-843222e1e57c",
                              ),

                              topImage(
                                "https://images.unsplash.com/photo-1524504388940-b1c1722653e1",
                              ),

                              topImage(
                                "https://images.unsplash.com/photo-1515886657613-9f3515b0c78f",
                              ),

                              Stack(
                                children: [

                                  topImage(
                                    "https://images.unsplash.com/photo-1503342217505-b0a15ec3261c",
                                  ),

                                  Positioned(
                                    bottom: 8,
                                    right: 8,
                                    child: Container(
                                      padding:
                                          const EdgeInsets
                                              .symmetric(
                                        horizontal:
                                            10,
                                        vertical: 4,
                                      ),
                                      decoration:
                                          BoxDecoration(
                                        color: Colors
                                            .green,
                                        borderRadius:
                                            BorderRadius
                                                .circular(
                                                    10),
                                      ),
                                      child:
                                          const Text(
                                        "Live",
                                        style:
                                            TextStyle(
                                          color: Colors
                                              .white,
                                          fontWeight:
                                              FontWeight
                                                  .bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 20,
                ),
                child: Row(
                  mainAxisAlignment:
                      MainAxisAlignment
                          .spaceBetween,
                  children: const [

                    Text(
                      "35% Discount",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    Text(
                      "1/5",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
              Padding(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 20,
                ),
                child: GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics:
                      const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 20,
                  childAspectRatio: 0.62,

                  children: [

                    productCard(
                      image:
                          "https://images.unsplash.com/photo-1524504388940-b1c1722653e1",
                      title:
                          "Lorem ipsum dress for women",
                      price: "\$35.00",
                      sale: true,
                    ),

                    productCard(
                      image:
                          "https://images.unsplash.com/photo-1487412720507-e7ab37603c6f",
                      title:
                          "Lorem ipsum stylish makeup",
                      price: "\$16.99",
                      sale: true,
                    ),

                    productCard(
                      image:
                          "https://images.unsplash.com/photo-1496747611176-843222e1e57c",
                      title:
                          "Fashion sunglasses",
                      price: "\$20.99",
                      sale: true,
                    ),

                    productCard(
                      image:
                          "https://images.unsplash.com/photo-1503342217505-b0a15ec3261c",
                      title:
                          "Modern casual wear",
                      price: "\$44.99",
                      sale: true,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  /// TIMER BOX
  static Widget timerBox(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
  static Widget monthText(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.black54,
        fontWeight: FontWeight.w500,
      ),
    );
  }
  static Widget topImage(String image) {
    return Container(
      width: 95,
      margin: const EdgeInsets.only(right: 10),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        image: DecorationImage(
          image: NetworkImage(image),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
  static Widget productCard({
    required String image,
    required String title,
    required String price,
    bool sale = false,
  }) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [

        Expanded(
          child: Stack(
            children: [

              ClipRRect(
                borderRadius:
                    BorderRadius.circular(18),
                child: Image.network(
                  image,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),

              if (sale)
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.pink,
                      borderRadius:
                          BorderRadius.circular(
                              10),
                    ),
                    child: const Text(
                      "-35%",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),

        const SizedBox(height: 10),

        Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 5),

        Text(
          price,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}