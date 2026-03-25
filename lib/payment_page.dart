import 'package:flutter/material.dart';
import 'package:zomato/order_confirmationpage.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 229, 233, 242),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 229, 233, 242),
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title: const Text(
          "Bill total: ₹1,521",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),

            // ── PAY ON DELIVERY ──
            const SectionLabel(text: "PAY ON DELIVERY"),
            const SizedBox(height: 8),
            CustomBox(
              children: [
                PaymentRow(
                  icon: Icons.payment_outlined,
                  text: "Pay on delivery",
                ),
                const WarningBanner(
                  message:
                      "Cash on delivery is not available on orders above ₹1,500. Please pay online to proceed.",
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ── CARDS ──
            const SectionLabel(text: "CARDS"),
            const SizedBox(height: 8),
            CustomBox(
              children: [
                PaymentRow(
                  icon: Icons.credit_card_outlined,
                  text: "Add credit or debit cards",
                  showAdd: true,
                ),
                const Divider(height: 1, color: Color(0xFFEEEEEE)),
                PaymentRow(
                  customIcon: _PluxeeIcon(),
                  text: "Add Pluxee",
                  showAdd: true,
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ── PAY BY ANY UPI APP ──
            const SectionLabel(text: "PAY BY ANY UPI APP"),
            const SizedBox(height: 8),
            CustomBox(
              children: [
                PaymentRow(
                  customIcon: _WarningCircleIcon(),
                  text: "UPI apps not installed",
                  subtitle: "Install any UPI app to make payments",
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ── WALLETS ──
            const SectionLabel(text: "WALLETS"),
            const SizedBox(height: 8),
            CustomBox(
              children: [
                PaymentRow(
                  customIcon: _AmazonPayIcon(),
                  text: "Amazon Pay Balance",
                  showAdd: true,
                ),
                const Divider(height: 1, color: Color(0xFFEEEEEE)),
                PaymentRow(
                  customIcon: _MobikwikIcon(),
                  text: "Mobikwik",
                  showAdd: true,
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ── NETBANKING ──
            const SectionLabel(text: "NETBANKING"),
            const SizedBox(height: 8),
            CustomBox(
              children: [
                PaymentRow(
                  icon: Icons.account_balance_outlined,
                  text: "Netbanking",
                  showAdd: true,
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ── PAY LATER ──
            const SectionLabel(text: "PAY LATER"),
            const SizedBox(height: 8),
            CustomBox(children: [
              PaymentRow(text: "Amazon Pay Later",customIcon: _AmazonPayIcon(),showAdd: true,),
             const Divider(height: 1, color: Color(0xFFEEEEEE)),
            CustomBox(children: [
              PaymentRow(text: "LazyPay",showAdd: true,icon: Icons.trip_origin,)
            ],
            ),
            ],
            ),
            const SizedBox(height: 30),
            SizedBox(width: double.infinity,height: 60,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red
                ),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context)=> OrderConfirmationPage()));
                },
                child: const Text('Order Placed',style: TextStyle(
                  color: Colors.white,fontSize: 16
                ),),
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}

// ─── Section Label ─────────────────────────────────────────────────────────────
class SectionLabel extends StatelessWidget {
  final String text;
  const SectionLabel({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: Color(0xFF9E9E9E),
        letterSpacing: 1.2,
      ),
    );
  }
}

// ─── Custom White Box Container ────────────────────────────────────────────────
class CustomBox extends StatelessWidget {
  final List<Widget> children;
  const CustomBox({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}

// ─── Payment Row ───────────────────────────────────────────────────────────────
class PaymentRow extends StatelessWidget {
  final IconData? icon;
  final Widget? customIcon;
  final String text;
  final String? subtitle;
  final bool showAdd;

  const PaymentRow({
    super.key,
    this.icon,
    this.customIcon,
    required this.text,
    this.subtitle,
    this.showAdd = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          // Icon box
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFFF2F2F2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: customIcon ??
                  Icon(icon, color: Colors.black87, size: 22),
            ),
          ),
          const SizedBox(width: 14),
          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  text,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 3),
                  Text(
                    subtitle!,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF9E9E9E),
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (showAdd)
            const Icon(Icons.add, color: Color(0xFFE23744), size: 22),
        ],
      ),
    );
  }
}

// ─── Warning Banner ────────────────────────────────────────────────────────────
class WarningBanner extends StatelessWidget {
  final String message;
  const WarningBanner({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF0F1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        message,
        style: const TextStyle(
          fontSize: 13,
          color: Color(0xFFE23744),
          height: 1.4,
        ),
      ),
    );
  }
}

// ─── Custom Icon Widgets ───────────────────────────────────────────────────────

class _PluxeeIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(4),
      ),
      child: const Text(
        'pluxee',
        style: TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }
}

class _WarningCircleIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey.shade400, width: 1.5),
      ),
      child: const Center(
        child: Icon(Icons.priority_high_rounded, size: 18, color: Colors.black54),
      ),
    );
  }
}

class _AmazonPayIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: const BoxDecoration(
        color: Color(0xFF232F3E),
        shape: BoxShape.circle,
      ),
      child: const Center(
        child: Text(
          'pay',
          style: TextStyle(
            color: Colors.white,
            fontSize: 9,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class _MobikwikIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: const BoxDecoration(
        color: Color(0xFF1A3FC4),
        shape: BoxShape.circle,
      ),
      child: const Center(
        child: Text(
          'M',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}