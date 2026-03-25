import 'package:flutter/material.dart';
import 'package:zomato/kfc.dart';
import 'package:zomato/main.dart';
import 'package:zomato/track_orderpage.dart';

void main() {
  runApp(const MaterialApp(home: OrderConfirmationPage()));
}

class OrderConfirmationPage extends StatelessWidget {
  const OrderConfirmationPage({super.key});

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
          'Order Confirmation',
          style: TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildSuccessHeader(),
            const SizedBox(height: 8),
            _buildOrderMeta(),
            const SizedBox(height: 8),
            _buildTrackingSteps(),
            const SizedBox(height: 8),
            _buildOrderSummary(),
            const SizedBox(height: 8),
            _buildDeliveryAddress(),
            const SizedBox(height: 8),
            _buildBottomButtons(context),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // ─── 1. GREEN SUCCESS HEADER ───────────────────────────────────────────────
  Widget _buildSuccessHeader() {
    return Container(
      width: double.infinity,
      color: const Color(0xFFE8F5E9),
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: const BoxDecoration(
              color: Color(0xFF2E7D32),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check, color: Colors.white, size: 36),
          ),
          const SizedBox(height: 12),
          const Text(
            'Order placed!',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1B5E20),
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Your order has been accepted',
            style: TextStyle(fontSize: 13, color: Color(0xFF388E3C)),
          ),
        ],
      ),
    );
  }

  // ─── 2. ORDER ID + ETA ─────────────────────────────────────────────────────
  Widget _buildOrderMeta() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        children: [
          _metaRow('Order ID', '#ORD-482910', valueColor: Colors.black87),
          const SizedBox(height: 8),
          _metaRow('Estimated delivery', '30–35 min', valueColor: Color(0xFFE53935)),
        ],
      ),
    );
  }

  Widget _metaRow(String label, String value, {required Color valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 13, color: Colors.grey)),
        Text(value, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: valueColor)),
      ],
    );
  }

  // ─── 3. TRACKING STEPS ────────────────────────────────────────────────────
  Widget _buildTrackingSteps() {
    final steps = ['Order\nplaced', 'Preparing', 'On the\nway', 'Delivered'];
    final completedSteps = 2; // 0-indexed: first 2 done

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Delivery tracking',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 16),
          Row(
            children: List.generate(steps.length, (i) {
              final bool done = i <= completedSteps;
              final bool isLast = i == steps.length - 1;
              return Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: done ? const Color(0xFFE53935) : const Color(0xFFFFCDD2),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              done ? Icons.check : Icons.circle,
                              color: Colors.white,
                              size: done ? 16 : 8,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            steps[i],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 10,
                              color: done ? const Color(0xFFE53935) : Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (!isLast)
                      Expanded(
                        child: Container(
                          height: 2,
                          margin: const EdgeInsets.only(bottom: 22),
                          color: i < completedSteps
                              ? const Color(0xFFE53935)
                              : const Color(0xFFFFCDD2),
                        ),
                      ),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  // ─── 4. ORDER SUMMARY ─────────────────────────────────────────────────────
  Widget _buildOrderSummary() {
    final items = [
      {'label': '1x Paneer Butter Masala', 'amount': '₹280', 'isDiscount': false},
      {'label': '1x Butter Naan (x2)', 'amount': '₹80', 'isDiscount': false},
      {'label': 'Delivery fee', 'amount': '₹30', 'isDiscount': false},
      {'label': 'GST & charges', 'amount': '₹22', 'isDiscount': false},
      {'label': 'Coupon discount (TRYNEW)', 'amount': '-₹50', 'isDiscount': true},
    ];

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Order summary',
            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          ...items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      item['label'] as String,
                      style: TextStyle(
                        fontSize: 13,
                        color: item['isDiscount'] as bool
                            ? const Color(0xFF388E3C)
                            : Colors.grey[600],
                      ),
                    ),
                    Text(
                      item['amount'] as String,
                      style: TextStyle(
                        fontSize: 13,
                        color: item['isDiscount'] as bool
                            ? const Color(0xFF388E3C)
                            : Colors.black87,
                      ),
                    ),
                  ],
                ),
              )),
          const Divider(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('Total paid',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
              Text('₹362',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }

  // ─── 5. DELIVERY ADDRESS ──────────────────────────────────────────────────
  Widget _buildDeliveryAddress() {
    return Container(
      color: Colors.white,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text('Delivery address',
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          SizedBox(height: 8),
          Text(
            '12, Anna Nagar East, Chennai - 600102',
            style: TextStyle(fontSize: 13, color: Colors.grey, height: 1.5),
          ),
        ],
      ),
    );
  }

  // ─── 6. BOTTOM BUTTONS ────────────────────────────────────────────────────
  Widget _buildBottomButtons(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE53935),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=> FirstPage()));
              },
              child: const Text('Back to Home',
                  style: TextStyle(color: Colors.white, fontSize: 13)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                side: const BorderSide(color: Color(0xFFE53935)),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (context)=> TrackOrderpage()));
              },
              child: const Text('Track Order',
                  style: TextStyle(color: Color(0xFFE53935), fontSize: 13)),
            ),
          ),
        ],
      ),
    );
  }
}