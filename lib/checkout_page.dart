import 'package:flutter/material.dart';
import 'payment_page.dart';

class CheckoutPage extends StatefulWidget {
  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  double itemTotal = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:const Color.fromARGB(255, 229, 233, 242),
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text("KFC"),
        leading: const BackButton(),
      ),
      body: SingleChildScrollView(   // ✅ Move scroll view here
        child: Column(
          children: [

            // 🔵 Blue savings container
            Container(
              padding: const EdgeInsets.all(12),
              color: Colors.blue.shade50,
              child: const Row(
                children: [
                  Icon(Icons.savings, color: Color.fromARGB(255, 53, 123, 180)),
                  SizedBox(width: 8),
                  Text(
                    "You saved ₹1,849 on this order",
                    style: TextStyle(color: Colors.blue),
                  ),
                ],
              ),
            ),

            // 🟠 Orange gold container
            Container(
              color: Colors.orange.shade50,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        SizedBox(width: 20),
                        Icon(Icons.workspace_premium),
                        SizedBox(width: 6),
                        Text("Get Gold for 3 month at ₹1",style: TextStyle(
                  fontWeight: FontWeight.bold),
                  ),

                       Spacer(),  // ✅ Better than SizedBox(width: 100)

                        Container(
                          width: 80,
                          height: 30,
                          decoration: BoxDecoration(
                            color: Colors.orange.shade50,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.red, width: 2),
                          ),
                          child: Center(
                            child: Text(
                              "Add",
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ),
                      ],
                    ),

                   Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Enjoy FREE delivery above ₹99 and extra",style: TextStyle(fontSize: 10),),
                      SizedBox(height: 5),
                      Row(
                        children: [
                          Text("offers with gold",style: TextStyle(fontSize: 10),),
                          Spacer(),
                          Text("₹1"),
                          ],),SizedBox(height: 10),
                          Text("Learn more",style: TextStyle(fontSize: 15),),
                          ],
                          ),
                          )
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),color: Colors.white
                ),
                child: Column(
                  children: [
                     CartItem(
                      itemName: "Mad Duo Meal",price: 499,),
                      CartItem(
                        itemName: "Peri Peri Grand Feast",price: 649,),
                      CartItem(itemName: "Thrice As Nice",price: 649,),
                      SizedBox(height: 10),
                      Row(
              children: [
                Icon(Icons.add,color: Colors.red,),
                SizedBox(width: 10,),
                Text("Add more items",style: TextStyle(
                  color: Colors.red,fontWeight: FontWeight.bold
                ),),
                
              ],
            ),
            SizedBox(height: 20),
            SingleChildScrollView(scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                 Container(
                  width: 230,
                  height: 30,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey, width: 1),
                    ),
                    child: Row(
                      children: [
                        SizedBox(width: 8),
                        Icon(Icons.edit_note,size: 18,color: Colors.grey,),
                        SizedBox(width: 6),
                        Text("Add a note for the restaurant",style: TextStyle(color: Colors.grey),
                        ),
                        ],
                        ),
                        ),
                    SizedBox(width: 20),
                    Container(
                      width: 200,
                      height: 30,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey, width: 1),
                        ),
                        child: Row(
                          children: [
                            SizedBox(width: 6),
                            Icon(
                              Icons.restaurant,
                              size: 16,
                              color: Colors.grey,
                              ),
                              SizedBox(width: 5),
                              Text("Don't send cutlery",style: TextStyle(color: Colors.grey),
                              ),
                              ],
                              ),
                              )
                              ],
                              ) ,
                              ),
                              SizedBox(height: 20,)
                      ],
                ),
              ),
            ),
            
            SingleChildScrollView(scrollDirection: Axis.horizontal,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10)
                ),
                
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Complete your meal with"),
                      SizedBox(height: 20,),
                      Row(
                        children: [
                      MealCard(name: "Zinger Burger", price: "₹344.28", imageUrl: "assets/images/mixed_zinger_burger.jpeg", ),
                      SizedBox(width: 20,),
                      MealCard(name: "Roll Meal", price: "₹420.23", imageUrl: "assets/images/chicken roll meal.jpeg", ),
                      SizedBox(width: 20,),
                      MealCard(name: "Classic Roll", price: "₹200.34", imageUrl: "assets/images/classicchickenroll.jpeg", ),
                      SizedBox(width: 20,),
                      MealCard(name: "Classic Burger", price: "₹450.23", imageUrl: "assets/images/classiczingerburger.jpeg", ),
                      SizedBox(width: 20,),
                      MealCard(name: "Double Down", price: "₹250.73", imageUrl: "assets/images/doubledownburger.jpeg", ),
                      SizedBox(width: 20,),
                      MealCard(name: "korean and thai", price: "₹348.23", imageUrl: "assets/images/koreanandthai.jpeg", ),
                      SizedBox(width: 20,),
                      
                      
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),),
            
            Padding(
              padding: const EdgeInsets.all(10),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10)
                ),
                child:Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Unlock FLAT ₹50 OFF",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                "Add items worth ₹99 or more to unlock",
                style: TextStyle(color: Colors.blue, fontSize: 13),
              ),
            ],
          ),
        ), 
              ),
            ),
            ///////three container
            Padding(
  padding: const EdgeInsets.all(10),
  child: Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10)
    ),
    padding: EdgeInsets.all(10),
    
    
    child: Column(crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green),
            SizedBox(width: 10),
            Text("Upto 16% OFF applied"),
            SizedBox(width: 140),
            Text("-₹216.67", style: TextStyle(color: Colors.blue)),
          ],
        ),SizedBox(height: 6),
        Divider(
          color: const Color.fromARGB(255, 197, 196, 196),
          thickness: 1,
        ),
        Row(
          children: [
            Icon(Icons.check_circle, color: Colors.green),
            SizedBox(width: 10),
            Text("You saved ₹54 on delivery"),
            SizedBox(width: 140),
             
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(left: 30),
          child: Text("Auto-applied on your order",style: TextStyle(
            color: Colors.blue
          ),),
        ),
        Divider(
          color: const Color.fromARGB(255, 197, 196, 196),
          thickness: 1,
        ),
        Row(
          children: [
            Icon(Icons.percent_outlined, color: Colors.grey),
            SizedBox(width: 10),
            Text("View all coupons"),
            SizedBox(width: 140),
            SizedBox(width: 80,),
            Text(">")
          ],
        ),
      ],
    ),
  ),
),
//////////another three container
Padding(
  padding: const EdgeInsets.all(10),
  child: Container(
    width: double.infinity,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10)
    ),
    padding: EdgeInsets.all(10),
    
    
    child: Column(crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.timer,),
            SizedBox(width: 10),
            Text("Delivery in 35-40 mins"),
            
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(left: 30),
          child: Text("want this later?Schedule it"),
        ),
        SizedBox(height: 6),
        Divider(
          color: const Color.fromARGB(255, 197, 196, 196),
          thickness: 1,
        ),
        Row(
          children: [
            Icon(Icons.blinds_closed),
            SizedBox(width: 10),
            Text("Total Bill ₹2349.88 ₹1234"),
            SizedBox(width: 140),
             
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(left: 30),
          child: Text("Incl.taxes and charges",style: TextStyle(
            color: Colors.blue
          ),),
        ),
        Divider(
          color: const Color.fromARGB(255, 197, 196, 196),
          thickness: 1,
        ),
        Row(
          children: [
            Icon(Icons.percent_outlined, color: Colors.grey),
            SizedBox(width: 10),
            Text("View all coupons"),
            SizedBox(width: 140),
            SizedBox(width: 80,),
            Text(">")
          ],
        ),
      ],
    ),
  ),
),

            //items
            Padding(
              padding: const EdgeInsets.only(left: 10, ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                children: [ 
                  Padding(
  padding: const EdgeInsets.all(8.0),
  child: Column(
    children: [
      Text("CANCELLATION POLICY",style: TextStyle(color: Colors.grey),),
      Text("Help us reduce food waste by avoiding cancellations after placing,",
      style: TextStyle(color: Colors.grey,fontSize: 12),),
      Text("Your order. A 100% cancellation fee will be applied.",
      style: TextStyle(color: Colors.grey,fontSize: 12),)
    ],
  )
),

                ],
              ),
            ), 
            SizedBox(height: 80),
Container(
  width: double.infinity,
  height: 60,
  decoration: BoxDecoration(
    color: Colors.red
  ),
  child:ElevatedButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PaymentPage(
         
        ),
      ),
    );
  },
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.red
  ),
  child: const Text("Change Payment Method",style: TextStyle(
    color: Colors.white,fontSize: 18
  ),),
)
),
          ],
        ),
      ),
      
    );
  }
}
 //////////meal card
class MealCard extends StatelessWidget {
  // Step 1: declare what data this card needs
  final String name;
  final String price;
  final String imageUrl;
  // Step 2: constructor
  const MealCard({
    super.key,
    required this.name,
    required this.price,
    required this.imageUrl,
  });

  // Step 3: build the UI
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(
          imageUrl,
          height: 70,
          width: 90,
          fit: BoxFit.cover,
        ),
      ),
      Positioned(
      bottom: 8,
      right: 8,
      child: Container(
        width: 22,
        height: 22,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
        ),
        child: Center(
          child: const Icon(
            Icons.add_rounded,
            color: Color(0xFFE23744),
          ),
        ),
      ),
    ),
          ],
        ),
        Text(name),
        Text(price),
      ],
    );
  }
}
 
            
                              /////////cart item////////////
 
class CartItem extends StatefulWidget {
  final String itemName;
  final double price;

  const CartItem({
    super.key,
    required this.itemName,
    required this.price,
  });

  @override
  State<CartItem> createState() => _CartItemState();
}

class _CartItemState extends State<CartItem> {

  int count = 1;

  @override
  Widget build(BuildContext context) {

    double total = widget.price * count;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// Veg icon
          const Icon(Icons.change_history, color: Colors.red),

          const SizedBox(width: 10),

          /// Item details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  widget.itemName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 4),

                const Text(
                  "NOT ELIGIBLE FOR COUPONS",
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  "₹$total",
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          /// Quantity Box
          Container(
            width: 115,
            height: 30,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.red),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: const Icon(Icons.remove, size: 16),
                  onPressed: () {
                    setState(() {
                      if (count > 1) count--;
                    });
                  },
                ),

                Text("$count"),

                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: const Icon(Icons.add, size: 16),
                  onPressed: () {
                    setState(() {
                      count++;
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

