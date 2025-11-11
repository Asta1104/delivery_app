import 'package:delivery_app/features/checkout/payment_page.dart';
import 'package:delivery_app/features/home/pages/music.dart';
import 'package:delivery_app/features/order/order.dart';
import 'package:flutter/material.dart';
import '../widgets/top_header.dart';
import '../../qr/q_r_fab.dart';
import '../widgets/bottom_nav.dart';
import 'home_content.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;
  final homeScroll = ScrollController();

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      const HomeContent(),
      Order(
        onBackToHome: () => setState(() => selectedIndex = 0),
        onOpenPayment: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => PaymentPage(
                onSelectTab: (i) =>
                    setState(() => selectedIndex = i), // 👈 เปลี่ยนแท็บที่ Home
              ),
            ),
          );
        },
      ),
      const Music(),
    ];

    return Scaffold(
      appBar: selectedIndex == 0
          ? const PreferredSize(
              preferredSize: Size.fromHeight(136),
              child: TopHeader(),
            )
          : null,
      body: IndexedStack(index: selectedIndex, children: pages),
      floatingActionButton: selectedIndex == 0 ? const QRFab() : null,
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      bottomNavigationBar: BottomNav(
        currentIndex: selectedIndex, // ✅ ส่งค่าที่เลือกปัจจุบัน
        onTap: (i) => setState(() => selectedIndex = i),
      ),
    );
  }
}
