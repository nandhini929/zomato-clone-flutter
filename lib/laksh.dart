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

class AddToCartDemo extends StatefulWidget {
  const AddToCartDemo({super.key});

  @override
  State<AddToCartDemo> createState() => _AddToCartDemoState();
}

class _AddToCartDemoState extends State<AddToCartDemo> {
  int quantity = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: Center(
        child: quantity ==0 ?
        ElevatedButton(onPressed: () {
          setState(() {
            quantity++;
          });
        }, child: Text("ADD"),
        ):
        Row(
            mainAxisSize: MainAxisSize.min,
          children: [
           IconButton(onPressed: (){
            setState(() {
              if (quantity>0)quantity--;
            });
           }, icon: Icon(Icons.remove)),
           Text(quantity.toString(),
           style: TextStyle(fontSize: 18),),
           IconButton(onPressed: (){
            setState(() {
               quantity++;
            });
           }, icon: Icon(Icons.add),)
          ],
        )
      ),
    );
  }
}
