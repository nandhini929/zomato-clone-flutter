import 'package:flutter/material.dart';
import 'package:dotted_line/dotted_line.dart';
import 'dart:async';

class Kfc extends StatelessWidget {
  const Kfc({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 45),

            /// ================= HEADER =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  _circleIcon(Icons.arrow_back),
                  const Spacer(),
                  _searchBox(),
                  const SizedBox(width: 10),
                  _circleIcon(Icons.more_vert),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// ================= TITLE + RATING =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  const Text(
                    "KFC",
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.info_outline, size: 18),
                  const Spacer(),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Row(
                      children: [
                        Text("3.8",
                            style: TextStyle(color: Colors.white)),
                        Icon(Icons.star,
                            color: Colors.white, size: 14),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            /// ================= LOCATION =================
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Icon(Icons.location_on, size: 16),
                  SizedBox(width: 4),
                  Text("10 km • Seelanaickenpatti"),
                ],
              ),
            ),

            const SizedBox(height: 4),

            /// ================= TIME =================
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Icon(Icons.access_time, size: 16),
                  SizedBox(width: 4),
                  Text("25–30 mins • Schedule for later"),
                ],
              ),
            ),
            SizedBox( height: 10,), 
            Container(
                  height: 1,
                  color: const Color.fromARGB(255, 222, 220, 220),),
            
              Row(
  children: [
    Padding(
      padding: const EdgeInsets.only(top: 15, left: 20),
      child: SizedBox(
        width: 200,
        child: OfferSlidingText(),
      ),
    ),

    const Spacer(),

    Row(
      children: [
        const Text(
          "Offers",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        IconButton(
          icon: const Icon(Icons.keyboard_arrow_down),
          onPressed: () {
            // later: open bottom sheet / navigate
          },
        ),
      ],
    ),
  ],
),


SizedBox( height: 5,),
               Container( height: 10,
                  color: const Color.fromARGB(255, 233, 230, 230),
              ),

            const SizedBox(height: 20),

            /// ================= FILTERS =================
            SizedBox(
              height: 35,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: const [
                  _FilterChip("Filters"),
                  _FilterChip("Veg"),
                  _FilterChip("Non-veg"),
                  _FilterChip("Highly reordered"),
                ],
              ),
            ),

            const SizedBox(height: 10),
            const Divider(),

            /// ================= OFFER =================
            const Padding(
              padding: EdgeInsets.only(left: 20, top: 10),
              child: Text(
                "FLAT 50% OFF",
                style:
                    TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            const Padding(
              padding: EdgeInsets.only(left: 20, top: 4),
              child: Text(
                "View coupon details",
                style: TextStyle(color: Colors.grey),
              ),
            ),

            const SizedBox(height: 16),

            /// ================= FOOD ITEM CARD =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// LEFT CONTENT
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: const [
                                Icon(Icons.crop_square, size: 14),
                                SizedBox(width: 4),
                                Icon(Icons.local_fire_department,
                                    color: Colors.red, size: 14),
                              ],
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              "Peri Peri Grand Feast",
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: const [
                                Text("₹649",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold)),
                                SizedBox(width: 8),
                                Text(
                                  "₹1298",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    decoration:
                                        TextDecoration.lineThrough,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              "50% OFF",
                              style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.w500),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              "2 Peri Peri Leg + 4 Chicken Strip + 4 Wings",
                              style: TextStyle(color: Colors.grey),
                            ),
                            const Text(
                              "+ 1 Medium Popcorn + 1 Pepsi Pet",
                              style: TextStyle(color: Colors.grey),
                            ),
                            const Text(
                              "+ 2 Tandoori DIP",
                              style: TextStyle(color: Colors.grey),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              "NOT ELIGIBLE FOR COUPONS",
                              style: TextStyle(
                                  fontSize: 12, color: Colors.grey),
                            ),
                            const SizedBox(height: 20),
                            Row(
                              children: [
                                _circleIcon(
                                    Icons.bookmark_outline_outlined),
                                const SizedBox(width: 12),
                                _circleIcon(Icons.share),
                              ],
                            ),
                          ],
                        ),
                      ),

                      /// RIGHT IMAGE
                      Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.asset(
                              "assets/images/madduomeal.jpeg",
                              height: 120,
                              width: 120,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(height: 6),
                          _AddButton(),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  /// ======= FULL WIDTH DOTTED LINE (FIXED) =======
                  const DottedLine(
                    direction: Axis.horizontal,
                    lineLength: double.infinity,
                    lineThickness: 1,
                    dashLength: 4,
                    dashGapLength: 4,
                    dashColor: Colors.grey,
                  ),
                ],
              ),
            ),

             const SizedBox(height: 16),

            /// ================= FOOD ITEM CARD =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// LEFT CONTENT
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: const [
                                Icon(Icons.crop_square, size: 14),
                                SizedBox(width: 4),
                                Icon(Icons.local_fire_department,
                                    color: Colors.red, size: 14),
                              ],
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              "Mad Duo Meal",
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: const [
                                Text("₹499",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold)),
                                SizedBox(width: 8),
                                Text(
                                  "₹998",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    decoration:
                                        TextDecoration.lineThrough,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              "50% OFF",
                              style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.w500),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              "2 Peri Peri Leg + 4 Chicken Wings+",
                              style: TextStyle(color: Colors.grey),
                            ),
                            const Text(
                              "+ Large Chicken Popcorn+Tandoori DIP",
                              style: TextStyle(color: Colors.grey),
                            ),
                            
                            const SizedBox(height: 8),
                            const Text(
                              "NOT ELIGIBLE FOR COUPONS",
                              style: TextStyle(
                                  fontSize: 12, color: Colors.grey),
                            ),
                            const SizedBox(height: 20),
                            Row(
                              children: [
                                _circleIcon(
                                    Icons.bookmark_outline_outlined),
                                const SizedBox(width: 12),
                                _circleIcon(Icons.share),
                              ],
                            ),
                          ],
                        ),
                      ),

                      /// RIGHT IMAGE
                      Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.asset(
                              "assets/images/thricekfc.jpeg",
                              height: 120,
                              width: 120,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(height: 6),
                          _AddButton(),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  /// ======= FULL WIDTH DOTTED LINE (FIXED) =======
                  const DottedLine(
                    direction: Axis.horizontal,
                    lineLength: double.infinity,
                    lineThickness: 1,
                    dashLength: 4,
                    dashGapLength: 4,
                    dashColor: Colors.grey,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            /// ================= FOOD ITEM CARD =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// LEFT CONTENT
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: const [
                                Icon(Icons.crop_square, size: 14),
                                SizedBox(width: 4),
                                Icon(Icons.local_fire_department,
                                    color: Colors.red, size: 14),
                              ],
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              "Thrice As Nice",
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: const [
                                Text("₹649",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold)),
                                SizedBox(width: 8),
                                Text(
                                  "₹1298",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    decoration:
                                        TextDecoration.lineThrough,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              "50% OFF",
                              style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.w500),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              "3 Hot and Crispy + 3 Chicken Strip + 3",
                              style: TextStyle(color: Colors.grey),
                            ),
                            const Text(
                              "+ Wings + Large Chicken Popcorn",
                              style: TextStyle(color: Colors.grey),
                            ),
                             
                            const SizedBox(height: 8),
                            const Text(
                              "NOT ELIGIBLE FOR COUPONS",
                              style: TextStyle(
                                  fontSize: 12, color: Colors.grey),
                            ),
                            const SizedBox(height: 20),
                            Row(
                              children: [
                                _circleIcon(
                                    Icons.bookmark_outline_outlined),
                                const SizedBox(width: 12),
                                _circleIcon(Icons.share),
                              ],
                            ),
                          ],
                        ),
                      ),

                      /// RIGHT IMAGE
                      Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.asset(
                              "assets/images/jumbo.jpeg",
                              height: 120,
                              width: 120,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(height: 6),
                          _AddButton(),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  /// ======= FULL WIDTH DOTTED LINE (FIXED) =======
                  const DottedLine(
                    direction: Axis.horizontal,
                    lineLength: double.infinity,
                    lineThickness: 1,
                    dashLength: 4,
                    dashGapLength: 4,
                    dashColor: Colors.grey,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            /// ================= FOOD ITEM CARD =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// LEFT CONTENT
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: const [
                                Icon(Icons.crop_square, size: 14),
                                SizedBox(width: 4),
                                Icon(Icons.local_fire_department,
                                    color: Colors.red, size: 14),
                              ],
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              "Jumbo Ginger Meal",
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: const [
                                Text("₹699",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold)),
                                SizedBox(width: 8),
                                Text(
                                  "₹1398",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    decoration:
                                        TextDecoration.lineThrough,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              "50% OFF",
                              style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.w500),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              "2 Classic Zinger + 2 Pepsi Reusable + 4",
                              style: TextStyle(color: Colors.grey),
                            ),
                            const Text(
                              "Peri Peri Strip + Large Fries + 2 Tandoori",
                              style: TextStyle(color: Colors.grey),
                            ),
                            const Text(
                              "DIP",
                              style: TextStyle(color: Colors.grey),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              "NOT ELIGIBLE FOR COUPONS",
                              style: TextStyle(
                                  fontSize: 12, color: Colors.grey),
                            ),
                            const SizedBox(height: 20),
                            Row(
                              children: [
                                _circleIcon(
                                    Icons.bookmark_outline_outlined),
                                const SizedBox(width: 12),
                                _circleIcon(Icons.share),
                              ],
                            ),
                          ],
                        ),
                      ),

                      /// RIGHT IMAGE
                      Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.asset(
                              "assets/images/fullonbowl.jpeg",
                              height: 120,
                              width: 120,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(height: 6),
                          _AddButton(),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  /// ======= FULL WIDTH DOTTED LINE (FIXED) =======
                  const DottedLine(
                    direction: Axis.horizontal,
                    lineLength: double.infinity,
                    lineThickness: 1,
                    dashLength: 4,
                    dashGapLength: 4,
                    dashColor: Colors.grey,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            /// ================= FOOD ITEM CARD =================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// LEFT CONTENT
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: const [
                                Icon(Icons.crop_square, size: 14),
                                SizedBox(width: 4),
                                Icon(Icons.local_fire_department,
                                    color: Colors.red, size: 14),
                              ],
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              "Full On Bowl",
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: const [
                                Text("₹399",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold)),
                                SizedBox(width: 8),
                                Text(
                                  "₹798",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    decoration:
                                        TextDecoration.lineThrough,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              "50% OFF",
                              style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.w500),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              "Popcorn Chicken Rice Bowl + 1 peri peri",
                              style: TextStyle(color: Colors.grey),
                            ),
                            const Text(
                              "Leg + 2 Chicken Wings + pepsi Reusable",
                              style: TextStyle(color: Colors.grey),
                            ),
                            const Text(
                              "+ 2 Tandoori DIP",
                              style: TextStyle(color: Colors.grey),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              "NOT ELIGIBLE FOR COUPONS",
                              style: TextStyle(
                                  fontSize: 12, color: Colors.grey),
                            ),
                            const SizedBox(height: 20),
                            Row(
                              children: [
                                _circleIcon(
                                    Icons.bookmark_outline_outlined),
                                const SizedBox(width: 12),
                                _circleIcon(Icons.share),
                              ],
                            ),
                          ],
                        ),
                      ),

                      /// RIGHT IMAGE
                      Column(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.asset(
                              "assets/images/peri peri.jpeg",
                              height: 120,
                              width: 120,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(height: 6),
                          _AddButton(),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  /// ======= FULL WIDTH DOTTED LINE (FIXED) =======
                  const DottedLine(
                    direction: Axis.horizontal,
                    lineLength: double.infinity,
                    lineThickness: 1,
                    dashLength: 4,
                    dashGapLength: 4,
                    dashColor: Colors.grey,
                  ),
                ],
              ),
            ), 
             
             
            
          ],
        ),
      ),
    );
  }

  Widget _AddButton() {
    return OutlinedButton(onPressed: () {}, child: const Text("ADD +"));
  }

  Widget _circleIcon(IconData icon) {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: Colors.grey.shade300, blurRadius: 3),
        ],
      ),
      child: Icon(icon),
    );
  }

  Widget _searchBox() {
    return Container(
      height: 40,
      width: 120,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: Colors.grey.shade300, blurRadius: 3),
        ],
      ),
      child: const TextField(
        decoration: InputDecoration(
          hintText: "Search",
          border: InputBorder.none,
          prefixIcon: Icon(Icons.search),
        ),
      ),
    );
  }
}

 //slidertextanimation

 

class OfferSlidingText extends StatefulWidget {
  const OfferSlidingText({super.key});

  @override
  State<OfferSlidingText> createState() => _OfferSlidingTextState();
}

class _OfferSlidingTextState extends State<OfferSlidingText> {
  final List<String> offers = [
    "50% OFF up to ₹100",
    "Free delivery above ₹49",
    "Up to 50% OFF",
  ];

  int currentIndex = 0;
  bool isVisible = true;
  Timer? timer;

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(const Duration(seconds: 3), (_) async {
      // 1️⃣ hide current text
      setState(() {
        isVisible = false;
      });

      // wait for disappear animation
      await Future.delayed(const Duration(milliseconds: 600));

      // 2️⃣ change text
      setState(() {
        currentIndex = (currentIndex + 1) % offers.length;
      });

      // 3️⃣ show next text
      setState(() {
        isVisible = true;
      });
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30,
      child: AnimatedSlide(
        offset: isVisible ? Offset.zero : const Offset(0, -0.5),
        duration: const Duration(milliseconds: 400),
        child: AnimatedOpacity(
          opacity: isVisible ? 1 : 0,
          duration: const Duration(milliseconds: 400),
          child: Text(
            offers[currentIndex],
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}

/// ================= FILTER CHIP =================
class _FilterChip extends StatelessWidget {
  final String text;
  const _FilterChip(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 20),
      padding:
          const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Center(
        child: Text(text,
            style: const TextStyle(fontWeight: FontWeight.w500)),
      ),
    );
  }
}
