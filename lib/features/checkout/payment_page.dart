import 'package:delivery_app/features/checkout/payment_receipt_page.dart';
import 'package:delivery_app/features/home/widgets/bottom_nav.dart';
import 'package:flutter/material.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key, this.onSelectTab});

  /// ใช้เพื่อบอกหน้า Home ให้ย้ายแท็บเมื่อกด BottomNav ในหน้านี้
  final ValueChanged<int>? onSelectTab;

  static const primary = Color(0xFF117AAC);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // AppBar ไลน์น้ำเงิน + ลูกศรย้อนกลับ
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text(
          'ຊ່ອງທາງການຊຳລະ',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 15),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF5EB8D7), Color(0xFF117AAC)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          16,
          12,
          16,
          120,
        ), // เผื่อพื้นที่ให้ปุ่มล่าง
        children: const [
          Text(
            'ຊຳລະຜ່ານທະນາຄານ',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
          ),
          SizedBox(height: 8),
          _PaymentTile(logo: 'assets/images/bcel_one.png', title: 'BCEL ONE'),
          SizedBox(height: 10),
          _PaymentTile(logo: 'assets/images/ldb_trust.png', title: 'LDB'),
        ],
      ),

      // 🔻 ใช้ BottomNav ของคุณ + ปุ่ม "ເບິ່ງຄຳຖາມ" ด้านบน
      bottomNavigationBar: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ปุ่มช่วยเหลือ
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 15),
              child: SizedBox(
                height: 52,
                width: double.infinity,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Colors.blue),
                    backgroundColor: const Color(0xFFE8F3FA),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    // TODO: เปิด FAQ/แชตช่วยเหลือ
                  },
                  icon: const Icon(
                    Icons.support_agent,
                    color: primary,
                    size: 30,
                  ),
                  label: const Text(
                    'ເອີ້ນພະນັກງານ',
                    style: TextStyle(
                      color: primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),

            // ⬇️ BottomNav เดิมของคุณ
            BottomNav(
              currentIndex: 1, // หน้านี้อยู่แท็บ "ອໍເດີ້"
              onTap: (i) {
                if (i == 1) return; // อยู่แท็บเดียวกัน ไม่ทำอะไร
                onSelectTab?.call(i); // บอก Home ให้สลับแท็บ
                Navigator.pop(context); // ปิดหน้านี้กลับไป Home
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// การ์ดรายการธนาคาร: พื้นขาว, ไม่มีกรอบรอบหน้า, เงาบาง ๆ, มีลูกศรขวา
class _PaymentTile extends StatelessWidget {
  const _PaymentTile({required this.logo, required this.title});
  final String logo;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      elevation: 1,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () {
          Navigator.of(context).push(
  MaterialPageRoute(
    builder: (_) => PaymentReceiptPage(
      billNo: 'ABC335',
      table: 'A01',
      cashier: 'jack',
      createdAt: DateTime.now(), lines: [], subtotal: 0, vat: 0, total: 0,
    ),
  ),
);

        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  logo,
                  width: 36,
                  height: 36,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.black54),
            ],
          ),
        ),
      ),
    );
  }
}
