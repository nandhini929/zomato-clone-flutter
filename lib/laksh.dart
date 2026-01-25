import 'package:flutter/material.dart';

void main() {
  runApp(const Laksh());
}

class Laksh extends StatelessWidget {
  const Laksh({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AddToCartDemo(),
    );
  }
}

/* ------------------ MODEL ------------------ */
class FoodItem {
  String name;
  int price;
  int quantity;

  FoodItem({
    required this.name,
    required this.price,
    this.quantity = 0,
  });
}

/* ------------------ SCREEN ------------------ */
class AddToCartDemo extends StatefulWidget {
  const AddToCartDemo({super.key});

  @override
  State<AddToCartDemo> createState() => _AddToCartDemoState();
}

class _AddToCartDemoState extends State<AddToCartDemo> {
  List<FoodItem> items = [
    FoodItem(name: "Zinger Burger", price: 199),
    FoodItem(name: "Chicken Popcorn", price: 149),
    FoodItem(name: "French Fries", price: 99),
    FoodItem(name: "Pepsi", price: 49),
  ];

  int getTotalPrice() {
    int total = 0;
    for (var item in items) {
      total += item.price * item.quantity;
    }
    return total;
  }

  List<FoodItem> getCartItems() {
    return items.where((item) => item.quantity > 0).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("KFC Add to Cart"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                return foodItemCard(items[index]);
              },
            ),
          ),

          /// BOTTOM CART BAR
          if (getTotalPrice() > 0)
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.black,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// ITEM NAMES
                  ...getCartItems().map(
                    (item) => Text(
                      "${item.name} x ${item.quantity}",
                      style: const TextStyle(
                          color: Colors.white, fontSize: 14),
                    ),
                  ),

                  const SizedBox(height: 8),

                  /// TOTAL PRICE
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Total: ₹${getTotalPrice()}",
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        child: const Text("Checkout"),
                      )
                    ],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  /* ------------------ ITEM CARD ------------------ */
  Widget foodItemCard(FoodItem item) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 5),
                Text("₹${item.price}",
                    style: const TextStyle(fontSize: 16)),
              ],
            ),

            /// ADD / COUNTER LOGIC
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
                      mainAxisSize: MainAxisSize.min,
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
                  ),
          ],
        ),
      ),
    );
  }
}
