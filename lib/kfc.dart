import 'package:flutter/material.dart';
import 'package:dotted_line/dotted_line.dart';
import 'dart:async';
import 'checkout_page.dart';


/* ================= MODEL ================= */
class FoodItem {
  final String name;
  final int price;
  final int oldPrice;
  final String offerText;
  final List<String> description;
  final String couponText;
  
  int quantity;

  FoodItem({
    required this.name,
    required this.price,
    required this.oldPrice,
    required this.offerText,
    required this.description,
    required this.couponText,
    
    this.quantity = 0,
  });
}


/* ================= MAIN SCREEN ================= */
class Kfc extends StatefulWidget {
  const Kfc({super.key});

  @override
  State<Kfc> createState() => _KfcState();
}

class _KfcState extends State<Kfc> {
  final List<FoodItem> foodItems = [
     FoodItem(
    name: "Mad Duo Meal",
    price: 499,
    oldPrice: 998,
    offerText: "50% OFF",
    description: [
      "2 Peri Peri Leg + 4 Chicken Wings",
      "Large Chicken Popcorn + Tandoori DIP",
    ],
    couponText: "NOT ELIGIBLE FOR COUPONS",
    
  ),
  FoodItem(
    name: "Thrice As Nice",
    price: 649,
    oldPrice: 998,
    offerText: "50% OFF",
    description: [
      "2 Peri Peri Leg + 4 Chicken Wings",
      "Large Chicken Popcorn + Tandoori DIP",
    ],
    couponText: "NOT ELIGIBLE FOR COUPONS",
    
  ),
  FoodItem(
    name: "Zumbo Zinger Meal",
    price: 499,
    oldPrice: 998,
    offerText: "50% OFF",
    description: [
      "2 Peri Peri Leg + 4 Chicken Wings",
      "Large Chicken Popcorn + Tandoori DIP",
    ],
    couponText: "NOT ELIGIBLE FOR COUPONS",
    
  ),
  FoodItem(
    name: "Full-on Bowl Meal",
    price: 499,
    oldPrice: 998,
    offerText: "50% OFF",
    description: [
      "2 Peri Peri Leg + 4 Chicken Wings",
      "Large Chicken Popcorn + Tandoori DIP",
    ],
    couponText: "NOT ELIGIBLE FOR COUPONS",
    
  ),
  FoodItem(
    name: "Peri Peri Grand Feast",
    price: 499,
    oldPrice: 998,
    offerText: "50% OFF",
    description: [
      "2 Peri Peri Leg + 4 Chicken Wings",
      "Large Chicken Popcorn + Tandoori DIP",
    ],
    couponText: "NOT ELIGIBLE FOR COUPONS",
    
  ),
    
  ];

  int getTotalPrice() {
    int total = 0;
    for (var item in foodItems) {
      total += item.price * item.quantity;
    }
    return total;
  }

  List<FoodItem> getCartItems() {
    return foodItems.where((e) => e.quantity > 0).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 45),

                /// HEADER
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

                /// TITLE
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

                const SizedBox(height: 10),
                const Divider(),

                /// FOOD LIST
                ...List.generate(foodItems.length, (index) {
                  return _foodCard(
                    foodItems[index],
                    [
                      "assets/images/madduomeal.jpeg",
                      "assets/images/thricekfc.jpeg",
                      "assets/images/jumbo.jpeg",
                      "assets/images/fullonbowl.jpeg",
                      "assets/images/peri peri.jpeg",
                    ][index],
                  );
                }),
              ],
            ),
          ),

          /// ================= CART BAR =================
          if (getTotalPrice() > 0)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(16),
                color: Colors.red,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ...getCartItems().map((item) => Text(
                          "${item.name} x ${item.quantity}",
                          style: const TextStyle(color: Colors.white),
                        )),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Total ₹${getTotalPrice()}",
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                        ),
                        ElevatedButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CheckoutPage(
         
        ),
      ),
    );
  },
  child: const Text("Checkout"),
)


                      ],
                    )
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

    /* ================= FOOD CARD ================= */
  Widget _foodCard(FoodItem item, String image) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Column(
        children: [
          IntrinsicHeight( // ✅ ADDED (very important)
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// LEFT
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        "₹${item.price}",
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 15),
                      ),

                      // ✅ EXTRA TEXT (NOW IT WILL SHOW)
                      const SizedBox(height: 4),
                      Text(
                        item.offerText,
                        style: const TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 4),
                      Text(
                        item.couponText,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),

                      const SizedBox(height: 20),

                      // 🔒 BOOKMARK & SHARE (UNCHANGED)
                      Row(
                        children: [
                          _circleIcon(Icons.bookmark_outline),
                          const SizedBox(width: 12),
                          _circleIcon(Icons.share),
                        ],
                      )
                    ],
                  ),
                ),

                /// RIGHT (UNCHANGED)
                Column(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(
                        image,
                        height: 120,
                        width: 120,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 6),

                    /// ADD / COUNTER (UNCHANGED)
                    item.quantity == 0
                        ? OutlinedButton(
                            onPressed: () {
                              setState(() {
                                item.quantity = 1;
                              });
                            },
                            child: const Text("ADD"),
                          )
                        : Container(
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      item.quantity--;
                                    });
                                  },
                                  icon: const Icon(Icons.remove,
                                      color: Colors.white),
                                ),
                                Text(
                                  item.quantity.toString(),
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold),
                                ),
                                IconButton(
                                  onPressed: () {
                                    setState(() {
                                      item.quantity++;
                                    });
                                  },
                                  icon: const Icon(Icons.add,
                                      color: Colors.white),
                                ),
                              ],
                            ),
                          )
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const DottedLine(),
        ],
      ),
    );
  }


  /* ================= COMMON WIDGETS ================= */
  Widget _circleIcon(IconData icon) {
    return Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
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

/* ================= OFFER SLIDER (UNCHANGED) ================= */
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
      setState(() => isVisible = false);
      await Future.delayed(const Duration(milliseconds: 500));
      setState(() {
        currentIndex = (currentIndex + 1) % offers.length;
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
    return AnimatedOpacity(
      opacity: isVisible ? 1 : 0,
      duration: const Duration(milliseconds: 400),
      child: Text(offers[currentIndex]),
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


class CartItem {
  String id;
  String title;
  String imageUrl;
  int price;
  int quantity;

  CartItem({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.price,
    this.quantity = 1,
  });
}
