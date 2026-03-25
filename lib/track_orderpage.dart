import 'package:flutter/material.dart';
class TrackOrderpage extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
   return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Track Order',
          style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildMap(),
            _buildETABar(),
            const SizedBox(height: 8),
            _buildOrderStatus(),
            const SizedBox(height: 8),
            _buildAgentCard(),
          ],
        ),
      ),
    );
  }

Widget _buildMap() {
  return Container(
    height: 220,
    color: const Color(0xFF1a1a2e),
    child: Stack(
      children: [
          // ROUTE LINE
Positioned.fill(
  child: CustomPaint(
    painter: RoutePainter(),
  ),
),
        // PIN 1 — red dot
        Positioned(
          top: 80,
          left: 80,
          child: Container(
            width: 16,
            height: 16,
            decoration: const BoxDecoration(
              color: Colors.red,
              shape: BoxShape.circle,
            ),
          ),
        ),

        // PIN 2 — green dot
        Positioned(
          top: 110,
          right: 80,
          child: Container(
            width: 16,
            height: 16,
            decoration: const BoxDecoration(
              color: Colors.green,
              shape: BoxShape.circle,
            ),
          ),
        ),

        // BADGE — live tracking
        Positioned(
          top: 12,
          left: 12,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Live tracking',
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
        ),

      ],
    ),
  );
}

  Widget _buildETABar() {
    return Container(
      color: Colors.red,
      padding: EdgeInsets.all(15),
      child: Column(
        children: [
          Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,
            children: [
               Text("Arriving in",style: TextStyle(color: Colors.white),),
               Text("Order ID",style: TextStyle(color: Colors.white),)
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("28 mins",style: TextStyle(color: Colors.white,fontSize: 20,fontWeight: FontWeight.bold),),
              Text("#ORD-482910",style: TextStyle(color: Colors.white,fontSize: 16,fontWeight: FontWeight.bold),),
            ],
          ),
        ],
      ),
    );
  }

Widget _buildOrderStatus() {
  return Container(
    color: Colors.white,
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Order status"), // heading
        SizedBox(height: 16),
        Row(
          children: [
            Column(
              children: [
    Container(width: 24, height: 24, decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle)),
    Container(width: 2, height: 30, color: Colors.red),
    Container(width: 24, height: 24, decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle)),
    Container(width: 2, height: 30, color: Colors.red),
    Container(width: 24, height: 24, decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle)),
    Container(width: 2, height: 30, color: Colors.grey[300]),
    Container(width: 24, height: 24, decoration: BoxDecoration(color: Colors.grey[300], shape: BoxShape.circle)),
  ],
),
            SizedBox(width: 12),
            Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text("Order placed\n2:45 PM"),
    SizedBox(height: 24),   // line height gap
    Text("Preparing\n2:48 PM"),
    SizedBox(height: 24),
    Text("On the way\nRider picked up your order"),
    SizedBox(height: 24),
    Text("Delivered\nEst. 3:20 PM"),
  ],
)
          ],
        ),
      ],
    ),
  );
}

  Widget _buildAgentCard() {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Delivery agent"),
          SizedBox(height: 20,),
          Row( 
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: const Color.fromARGB(255, 252, 178, 178)
                ),
                child: Center(child: Text("RK",style: TextStyle(color: Colors.red,fontSize: 18),)),
              ),
              SizedBox(width: 10,),
              Column(
                children: [
                  Text("Rajesh Kumar"),
                  Text("4.8-1.243 delivery")
                ],
              ),
              Spacer(),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(width: 1,color: Colors.grey)
                ),
                child: Center(child: IconButton(onPressed: (){}, icon: Icon(Icons.call,color: Colors.red,),
                 )),
              ),
              Spacer(),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(width: 1,color: Colors.grey)
                ),
                child: Center(child: IconButton(onPressed: (){}, icon: Icon(Icons.message,color: Colors.red,))),
              )
            ],
          )
        ],
      ),
    ); // next step la fill pannuvom
  }
  }
class RoutePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    path.moveTo(88, 88);        // red dot start point
    path.quadraticBezierTo(
      size.width / 2, 40,       // curve middle point
      size.width - 88, 118,     // green dot end point
    );

    final metrics = path.computeMetrics();
  for (final metric in metrics) {
    double distance = 0;
    while (distance < metric.length) {
      // dash length — 8px draw pannuvom
      final start = distance;
      final end = (distance + 8).clamp(0, metric.length).toDouble();

      final extractedPath = metric.extractPath(start, end);
      canvas.drawPath(extractedPath, paint);

      // gap — 6px skip pannuvom
      distance += 8 + 6;
    }
  }

  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}