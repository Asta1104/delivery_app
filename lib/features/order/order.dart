import 'package:delivery_app/features/checkout/payment_receipt_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../cart/cart_controller.dart';

class Order extends StatelessWidget {
  const Order({
    super.key,
    this.billNo = 'ABC335',
    this.onOpenPayment,
    this.onBackToHome,
  });
  final String billNo;
  final VoidCallback? onOpenPayment;
  final VoidCallback? onBackToHome;

  static const primary = Color(0xFF117AAC);

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartController>();
    final itemCount = cart.lines.fold<int>(0, (s, e) => s + e.qty);
    final subTotal = cart.subtotal;
    final vat = (subTotal * 0.07).round();
    final grand = subTotal + vat;

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text(
          'ອໍເດີ້',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: Colors.white,
            fontSize: 18,
          ),
        ),
        leading: IconButton(
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
              onBackToHome?.call();
            }
          },
          icon: Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 15),
        ),
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 87, 168, 206),
                Color.fromARGB(255, 17, 122, 172),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(29),
          child: Container(
            color: Color(0xFFEDEFF2),
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Center(
              child:
                  // ชิปเลขบิล (ซ้าย)
                  Text(
                    'ເລກໃບບິນ: $billNo',
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
            ),
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
        children: [
          // หัวข้อกลุ่มรายการ (เหมือนภาพ)
          Padding(
            padding: const EdgeInsets.only(left: 2, bottom: 8, top: 6),
            child: Text(
              'ລາຍການເມນູທີ່ສັ່ງ',
              style: TextStyle(
                fontWeight: FontWeight.w800,
                color: Colors.black,
              ),
            ),
          ),

          // แสดงรายการแบบใหม่: ชื่อ/จำนวน/ราคา (ซ้าย) + เวลา/สถานะ (ขวา)
          for (final line in cart.lines)
            _OrderLineStyled(
              line: line,
              // ในระหว่างรอ API สถานะ/เวลา: ใช้ mock ง่าย ๆ
              status:
                  OrderStatus.done, // เปลี่ยนเป็น pending/canceled ตามจริงได้
              dateTime: DateTime.now(), // ใส่เวลาจากเซิร์ฟเวอร์ที่นี่
            ),

          const SizedBox(height: 16),
        ],
      ),

      // กล่องสรุปด้านล่าง “ติดล่าง”
      bottomNavigationBar: _SummaryBottomBar(
        itemCount: itemCount,
        subTotal: subTotal,
        vat: vat,
        grand: grand,
        onPay: onOpenPayment,
      ),
    );
  }
}

// ---------- แถวรายการแบบใหม่ ----------
enum OrderStatus { done, pending, canceled }

class _OrderLineStyled extends StatelessWidget {
  const _OrderLineStyled({
    required this.line,
    required this.status,
    required this.dateTime,
  });

  final CartLine line;
  final OrderStatus status;
  final DateTime dateTime;

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF117AAC);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // รูปภาพเมนู
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  line.item.image,
                  width: 120,
                  height: 90,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 10),

              // ข้อมูลฝั่งซ้าย
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ชื่อเมนู
                    Text(
                      line.item.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 5),
                    // จำนวน
                    Text(
                      'ຈຳນວນ: ${line.qty}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 20),
                    // ราคา
                    Text(
                      _kip(line.item.price),
                      style: const TextStyle(
                        fontSize: 15,
                        color: primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),

              // ฝั่งขวา: เวลา + ชิปสถานะ
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _fmtDateTime(dateTime),
                    style: const TextStyle(color: Colors.black45, fontSize: 12),
                  ),
                  const SizedBox(height: 40),
                  _StatusChip(status: status),
                ],
              ),
            ],
          ),
        ),
        // เส้นคั่นบาง ๆ ด้านล่าง
        const Divider(color: Color(0xFFE6E6E6), height: 1, thickness: 1),
      ],
    );
  }

  String _fmtDateTime(DateTime dt) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(dt.day)}/${two(dt.month)}/${dt.year} '
        '${two(dt.hour)}:${two(dt.minute)}:${two(dt.second)}';
  }

  String _kip(int price) {
    final s = price.toString();
    final b = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      b.write(s[i]);
      final pos = s.length - i - 1;
      if (pos % 3 == 0 && pos != 0) b.write(',');
    }
    return '${b.toString()} ກີບ';
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});
  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    // สี/ข้อความให้เหมือนภาพตัวอย่าง
    late Color bg;
    late Color fg;
    late String text;
    switch (status) {
      case OrderStatus.done:
        bg = const Color(0xFFE6F6EA);
        fg = const Color(0xFF2E7D32);
        text = 'ເຊັກແລ້ວ';
        break;
      case OrderStatus.pending:
        bg = const Color(0xFFFFF3E0);
        fg = const Color(0xFFEF6C00);
        text = 'ກຳລັງຈັດສົ່ງ';
        break;
      case OrderStatus.canceled:
        bg = const Color(0xFFFFEBEE);
        fg = const Color(0xFFC62828);
        text = 'ຍົກເລີກ';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: TextStyle(color: fg, fontWeight: FontWeight.w700, fontSize: 12),
      ),
    );
  }
}

// ---------- สรุปยอดล่างติดพื้น ----------
class _SummaryBottomBar extends StatelessWidget {
  const _SummaryBottomBar({
    required this.itemCount,
    required this.subTotal,
    required this.vat,
    required this.grand,
    required this.onPay,
  });

  final int itemCount, subTotal, vat, grand;
  final VoidCallback? onPay;
  static const primary = Color(0xFF117AAC);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
      color: Colors.white,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xFFDDDDDD), // ✅ เส้นขอบเทาอ่อนแต่เห็นชัด
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08), // ✅ เงาจาง
              offset: const Offset(0, 2),
              blurRadius: 6,
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'ລາຍການເມນູຂອງທ່ານ',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),
            _sumRow('ຈຳນວນ', '$itemCount ລາຍການ'),
            _sumRow('ລວມ', _kip(subTotal)),
            _sumRow('VAT (7%)', _kip(vat)),
            const Divider(height: 20),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'ລວມທັງໝົດ',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                  ),
                ),
                Text(
                  _kip(grand),
                  style: const TextStyle(
                    fontSize: 18,
                    color: primary,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  final cart = context.read<CartController>();
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => PaymentReceiptPage(
                        billNo: 'ABC335',
                        table: 'A01',
                        cashier: 'jack',
                        createdAt: DateTime.now(),
                        lines: cart.lines, // << ใช้ CartController.lines
                        subtotal:
                            cart.subtotal, // << getter ที่คำนวณยอดก่อน VAT
                        vat: cart.vat, // << getter VAT
                        total: cart.grandTotal, // << getter ยอดรวมสุทธิ
                      ),
                    ),
                  );
                },
                style: FilledButton.styleFrom(
                  backgroundColor: primary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(8)
                  )
                ),

                child: const Text('ຊຳລະບິນ',style: TextStyle(fontWeight: FontWeight.bold),),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _sumRow(String l, String r) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      children: [
        Expanded(
          child: Text(l, style: const TextStyle(color: Colors.black54)),
        ),
        Text(r, style: const TextStyle(fontWeight: FontWeight.w700)),
      ],
    ),
  );

  static String _kip(int price) {
    final s = price.toString();
    final b = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      b.write(s[i]);
      final pos = s.length - i - 1;
      if (pos % 3 == 0 && pos != 0) b.write(',');
    }
    return '${b.toString()} ກີບ';
  }
}
