import 'package:flutter/material.dart';
import 'dart:async';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:permission_handler/permission_handler.dart';
//import 'package:zomato/laksh.dart';
import 'kfc.dart';
//first git commit test

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: SplashScreen(),
  ));
}

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => FirstPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red,
      body: Center(
        child: Text("Zomato",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 30,
          fontStyle: FontStyle.italic
        ),
        ),
      ),
    );
  }
}
class FirstPage extends StatefulWidget{
  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  bool isOn = false;
  late stt.SpeechToText _speech;
bool _isListening = false;
TextEditingController searchController = TextEditingController();

  @override
void initState() {
  super.initState();
  _speech = stt.SpeechToText();
}
Future<void> _listen() async {
  var status = await Permission.microphone.request();

  if (status.isGranted) {
    if (!_isListening) {
      bool available = await _speech.initialize();
      if (available) {
        setState(() => _isListening = true);
        _speech.listen(
          onResult: (result) {
            setState(() {
              searchController.text = result.recognizedWords;
            });
          },
        );
      }
    } else {
      setState(() => _isListening = false);
      _speech.stop();
    }
  }
}

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: SingleChildScrollView(
        child: 
     
      Column(
        children: [
          SizedBox(
            height: 385,
            child: Container(
              
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
            begin: AlignmentGeometry.topCenter,
            end: AlignmentGeometry.bottomCenter,
            colors: [
              const Color.fromARGB(255, 251, 138, 138),
              const Color.fromARGB(255, 255, 0, 0)
            ])
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start, // top
                children: [
            SizedBox(height: 40), // top spacing
            Padding(
              padding: const EdgeInsets.only(left: 20),
              child: Row(
                children: [
                  Icon(Icons.location_on),
                  SizedBox(width: 2),
                  Text("Salem", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
                  IconButton(onPressed: () {}, icon: Icon(Icons.arrow_downward)),
                  SizedBox(width: 90),
                  Container(
                    height: 40,
                    width: 70,
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 255, 217, 120),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Color.fromARGB(255, 238, 169, 30), width: 2),
                    ),
                    child: Center(child: Text("GOLD", style: TextStyle(color: Color.fromARGB(255, 252, 155, 44)))),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20,),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20),
              child: Row(
                children: [
            // Search box
            Expanded(
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(blurRadius: 3),
                  ],
                  borderRadius: BorderRadius.circular(10),
                ),
                child: TextField(
                  controller: searchController,
                  style: TextStyle(fontSize: 20),
                  decoration: InputDecoration(
                    hintText: 'search',
                    border: InputBorder.none,
                    prefixIcon: Icon(Icons.search),
                    prefixIconColor: Colors.red,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isListening ? Icons.mic : Icons.mic_none,
                        color: Colors.red,
                      ),
                      onPressed: _listen,
                    ),
                  ),
                ),
              ),
            ),
            
            // Space between
            SizedBox(width: 10),
            
            // Switch
            Switch(
              value: isOn,
              onChanged: (value) {
                setState(() {
                  isOn = value;
                });
              },
              activeColor: Colors.red,
            ),
                ],
              ),
            ),
            
            
            SizedBox(height: 10,),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Text("MEALS UNDER ₹200",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 30,fontStyle: FontStyle.italic
                  ),
                  ),
                ),SizedBox(height: 30,),
                Padding(padding: EdgeInsets.only(left: 9),
                child: Transform.rotate(angle: -0.25,
                child: Image.asset('assets/images/pizza2-removebg-preview.png',
                width: 130,),),
                )
              ],
            ),
            SizedBox(height:0),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
            ClipPath(
              clipper: RibbonClipper(),
              child: Container(
                height: 35,
                width: 260,
                color: const Color.fromARGB(255, 6, 6, 6),
                alignment: Alignment.center,
                child: Text(
                  "BEST COUPONS + FREE DELIVERY",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ),Padding(
              padding: const EdgeInsets.only(left:350 ),
              child: Transform.rotate(
                angle: -0.25, // cross angle
                child: Image.asset(
                  
                  'assets/images/coin-removebg-preview.png',
                  width: 50,
                ),
              ),
            ),
            
            // Burger image
            Padding(
              padding: const EdgeInsets.only(left:270 ),
              child: Transform.rotate(
                angle: -0.25, // cross angle
                child: Image.asset(
                  'assets/images/chickenburger.jpg',
                  width: 0,
                ),
              ),
            ),
            
                ],
              ),
            ),
            
            
            
            SizedBox(height: 0,),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: TextButton(onPressed: () {}, child: Container(
                    width: 100,
                    height: 30,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      border: Border.all(
                        width: 2,
                        color: Colors.white
                      ),borderRadius: BorderRadius.circular(20)
                    ),
                    child: Center(child: Text("Order Now",style: TextStyle(
                      color: Colors.white
                    ),)),
                  ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 150),
                  child: Transform.rotate(
                    angle: -0.35, // cross angle
                    child: Image.asset(
                      'assets/images/chickenburger.jpg',
                      width: 80,
                    ),
                  ),
                ),
              ],
            ),
                ],
              ),
             
              
              
            ),
          ),
           SingleChildScrollView(
              scrollDirection: Axis.horizontal,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                  Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                
                  children: [
                     
                     Column(
                       children: [
                         Padding(
                           padding: const EdgeInsets.only(top: 20),
                           child: Image.asset('assets/images/all in one.jpeg',
                            width: 90,),
                         ),
                         Padding(
                           padding: const EdgeInsets.only(left: 0),
                           child: Center(child: Text("All")),
                         )
                       ],
                     ),

                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20,top: 20),
                            child: Image.asset('assets/images/biriyani.png',
                            width: 50,),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 10,left: 15),
                            child: Center(child: Text("Biriyani")),
                            
                            
                          ),
                        ],
                      ),

                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 35,top: 20),
                            child: Image.asset('assets/images/chicken.jpeg',
                            width: 65,),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 16,left: 30),
                            child: Center(child:Text("Chicken")),
                            
                            
                          ),
                          
                        ],
                      ),

                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 30,top: 20),
                            child: Image.asset('assets/images/pizza2-removebg-preview.png',
                            width: 80,),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 8,left: 15),
                            child: Center(child: Text("Pizza"),),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 25,top: 20),
                            child: Image.asset('assets/images/chickenburger.jpg',
                            width: 55,),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(top: 9,left: 15),
                            child: Center(child:Text("Burger")),
                            
                            
                          ),
                          
                        ],
                      ),
    
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10,top: 10),
                  child: Container(
                    height: 2,
                    width: 440,
                    color: const Color.fromARGB(255, 225, 221, 221),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(15),
                  child: Row(
                    children: [
                      Container(
                        width: 90,
                        height: 30,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          boxShadow: [
                            BoxShadow(blurRadius: 2,color: const Color.fromARGB(255, 204, 201, 201))
                          ]
                        ),
                        child: Center(child: Text("Filters",style: TextStyle(fontWeight: FontWeight.bold),)),
                      ),
                      Padding(padding: EdgeInsets.only(left: 20),
                      child: Container(
                        width: 90,
                        height: 30,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          boxShadow: [
                            BoxShadow(blurRadius: 2,color: const Color.fromARGB(255, 204, 201, 201))
                          ]
                        ),
                        child: Center(child: Text("Veg",style: TextStyle(fontWeight: FontWeight.bold),)),
                      ),
                      ),
                      Padding(padding: EdgeInsets.only(left: 20),
                      child: Container(
                        width: 90,
                        height: 30,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          boxShadow: [
                            BoxShadow(blurRadius: 2,color: const Color.fromARGB(255, 204, 201, 201))
                          ]
                        ),
                        child: Center(child: Text("Non-veg",style: TextStyle(fontWeight: FontWeight.bold),)),
                      ),
                      ),
                      Padding(padding: EdgeInsets.only(left: 20),
                      child: Container(
                        
                        height: 30,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5),
                          boxShadow: [
                            BoxShadow(blurRadius: 2,color: const Color.fromARGB(255, 204, 201, 201))
                          ]
                        ),
                        child: Center(child: Text("Highly recommended",style: TextStyle(fontWeight: FontWeight.bold),)),
                      ),
                      ),
                    ],
                  ),
                ),
                  
                 Padding(
                   padding: const EdgeInsets.only(left: 20,top: 10),
                   child: Text("RECOMMENDED FOR YOU",style: TextStyle(
                    color: Colors.grey
                   ),),
                 ),
                 Padding(
  padding: EdgeInsets.only(left: 20, top: 20),
  child: Container(
    width: 400,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 6,
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // 🔹 Image
        ClipRRect(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(20),
          ),
          child: Image.asset(
            'assets/images/kochai varuval.jpeg',
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),

        // 🔹 Space
        SizedBox(height: 10),

        // 🔹 Texts
        Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Salem Kochai Varuval',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                 Padding(
  padding: const EdgeInsets.only(left: 110),
  child: Container(
    height: 30,
    width: 60, // little more space for icon
    decoration: BoxDecoration(
      color: const Color.fromARGB(255, 28, 171, 28),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.star,
          color: Colors.white,
          size: 16,
        ),
        SizedBox(width: 4),
        Text(
          "4.1",
          style: TextStyle(color: Colors.white),
        ),
      ],
    ),
  ),
)

                ],
              ),
              SizedBox(height: 4),
              Text(
                'Spicy traditional dish',
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),
              SizedBox(
                height: 4,
              ),
              Text("50% OFF up to ₹100")
            ],
          ),
        ),
      ],
    ),
  ),
),
Padding(
  padding: EdgeInsets.only(left: 20, top: 20),
  child: Container(
    width: 400,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 6,
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // 🔹 Image
        ClipRRect(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(20),
          ),
          child: Image.asset(
            'assets/images/barbiequeen.jpeg',
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),

        // 🔹 Space
        SizedBox(height: 10),

        // 🔹 Texts
        Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Barbiequeen Restuarent',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                 Padding(
  padding: const EdgeInsets.only(left: 90),
  child: Container(
    height: 30,
    width: 60, // little more space for icon
    decoration: BoxDecoration(
      color: const Color.fromARGB(255, 28, 171, 28),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.star,
          color: Colors.white,
          size: 16,
        ),
        SizedBox(width: 4),
        Text(
          "4.1",
          style: TextStyle(color: Colors.white),
        ),
      ],
    ),
  ),
)

                ],
              ),
              SizedBox(height: 4),
              Text(
                'Spicy traditional dish',
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),
              SizedBox(
                height: 4,
              ),
              Text("50% OFF up to ₹100")
            ],
          ),
        ),
      ],
    ),
  ),
),
Padding(
  padding: EdgeInsets.only(left: 20, top: 20),
  child: Container(
    width: 400,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 6,
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
          GestureDetector(
            onTap: () {
             // Navigator.push(context, MaterialPageRoute(builder: (context)=>Laksh()));
            },
            child: ClipRRect(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(20),
          ),
          child: Image.asset(
            'assets/images/lakshmeals.jpeg',
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
          ),
        // 🔹 Image
        

        // 🔹 Space
        SizedBox(height: 10),

        // 🔹 Texts
        Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Lakshmeals Restuarent',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                 Padding(
  padding: const EdgeInsets.only(left: 90),
  child: Container(
    height: 30,
    width: 60, // little more space for icon
    decoration: BoxDecoration(
      color: const Color.fromARGB(255, 28, 171, 28),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.star,
          color: Colors.white,
          size: 16,
        ),
        SizedBox(width: 4),
        Text(
          "4.1",
          style: TextStyle(color: Colors.white),
        ),
      ],
    ),
  ),
)

                ],
              ),
              SizedBox(height: 4),
              Text(
                'Spicy traditional dish',
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),
              SizedBox(
                height: 4,
              ),
              Text("50% OFF up to ₹100")
            ],
          ),
        ),
      ],
    ),
  ),
),
Padding(
  padding: EdgeInsets.only(left: 20, top: 20),
  child: Container(
    width: 400,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 6,
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
      GestureDetector(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => Kfc()),);
        },
        child: ClipRRect(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(20),
          ),
          child: Image.asset(
            'assets/images/kfc.jpeg',
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
      )
        // 🔹 Image
        
          
          
        ),

        // 🔹 Space
        SizedBox(height: 10),

        // 🔹 Texts
        Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'KFC',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                 Padding(
  padding: const EdgeInsets.only(left: 270),
  child: Container(
    height: 30,
    width: 60, // little more space for icon
    decoration: BoxDecoration(
      color: const Color.fromARGB(255, 28, 171, 28),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.star,
          color: Colors.white,
          size: 16,
        ),
        SizedBox(width: 4),
        Text(
          "4.1",
          style: TextStyle(color: Colors.white),
        ),
      ],
    ),
  ),
)

                ],
              ),
              SizedBox(height: 4),
              Text(
                'KFC',
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),
              SizedBox(
                height: 4,
              ),
              Text("50% OFF up to ₹100")
            ],
          ),
        ),
      ],
    ),
  ),
),
Padding(
  padding: EdgeInsets.only(left: 20, top: 20),
  child: Container(
    width: 400,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 6,
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // 🔹 Image
        ClipRRect(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(20),
          ),
          child: Image.asset(
            'assets/images/malardhaba.jpeg',
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),

        // 🔹 Space
        SizedBox(height: 10),

        // 🔹 Texts
        Padding(
          padding: EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    'Malardhaba Restuarent',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                 Padding(
  padding: const EdgeInsets.only(left: 90),
  child: Container(
    height: 30,
    width: 60, // little more space for icon
    decoration: BoxDecoration(
      color: const Color.fromARGB(255, 28, 171, 28),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.star,
          color: Colors.white,
          size: 16,
        ),
        SizedBox(width: 4),
        Text(
          "4.1",
          style: TextStyle(color: Colors.white),
        ),
      ],
    ),
  ),
)

                ],
              ),
              SizedBox(height: 4),
              Text(
                'Spicy traditional dish',
                style: TextStyle(
                  color: Colors.grey,
                ),
              ),
              SizedBox(
                height: 4,
              ),
              Text("50% OFF up to ₹100")
            ],
          ),
        ),
      ],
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
}
class RibbonClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    path.moveTo(10, 0);
    path.lineTo(size.width - 10, 0);
    path.lineTo(size.width, size.height / 2);
    path.lineTo(size.width - 10, size.height);
    path.lineTo(10, size.height);
    path.lineTo(0, size.height / 2);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
