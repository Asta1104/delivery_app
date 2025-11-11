import 'package:flutter/material.dart';
import 'package:delivery_app/features/cart/cart_controller.dart'; // <- เพื่อใช้ CartLine

class PaymentReceiptPage extends StatelessWidget {
  const PaymentReceiptPage({
    super.key,
    required this.billNo,
    required this.table,
    required this.cashier,
    required this.createdAt,
    required this.lines,
    required this.subtotal,
    required this.vat,
    required this.total,
  });

  final String billNo;
  final String table;
  final String cashier;
  final DateTime createdAt;
  final List<CartLine> lines;

  final int subtotal;
  final int vat;
  final int total;

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF117AAC);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          'ໃບບິນ',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF42A5D8), primary],
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          // พื้นหลังลายจาง ๆ

          // เนื้อหา
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 50, 16, 120),
            child: Column(
              children: [
                // ติ๊กเขียว + "จ่ายบิลแล้ว"
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    CircleAvatar(
                      radius: 12,
                      backgroundColor: Colors.green,
                      child: Icon(Icons.check, color: Colors.white),
                    ),
                    SizedBox(width: 8),
                    Text(
                      'ຈ່າຍເງິນແລ້ວ',
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 24),

                // กล่องใบเสร็จ
                Material(
                  elevation: 6,
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ชื่อร้าน / โต๊ะ
                        Center(
                          child: const Text(
                            'Bar 335',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Center(
                          child: Text(
                            'ໂຕະ $table',
                            style: const TextStyle(
                              color: primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),

                        // แถวข้อมูลหัวบิล
                        _infoRow('ເລກບິນ:', billNo, alignRight: true),
                        _infoRow(
                          'ເວລາອອກ:',
                          _fmtDate(createdAt),
                          alignRight: true,
                        ),
                        _infoRow('ຜູ້ຮັບງວດ:', cashier, alignRight: true),
                        const SizedBox(height: 10),

                        // ตารางรายการ
                        _receiptLinesTable(lines),
                        const SizedBox(height: 10),

                        // รวมยอด
                        _amountLine('${lines.length} ລາຍການ', _kip(subtotal)),
                        _amountLine('VAT (7%)', _kip(vat)),
                        const SizedBox(height: 6),
                        _amountLine(
                          'ລາຄາລວມທັງໝົດ',
                          _kip(total),
                          bold: true,
                          labelSize: 14,
                          valueSize: 20,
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
      // ปุ่มปิดล่าง
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: SizedBox(
            height: 48,
            child: FilledButton(
              onPressed: () => Navigator.pop(context),
              style: FilledButton.styleFrom(
                backgroundColor: primary,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'ປິດ',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ---------- helpers ----------

  static String _fmtDate(DateTime dt) {
    // 30/10/2025 10:45:03
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(dt.day)}/${two(dt.month)}/${dt.year} '
        '${two(dt.hour)}:${two(dt.minute)}:${two(dt.second)}';
  }

  static String _num(int value) {
    final s = value.toString();
    final b = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      b.write(s[i]);
      final pos = s.length - i - 1;
      if (pos % 3 == 0 && pos != 0) b.write(',');
    }
    return b.toString();
  }

  static String _kip(int n) {
    final s = n.toString();
    final b = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      b.write(s[i]);
      final pos = s.length - i - 1;
      if (pos % 3 == 0 && pos != 0) b.write(',');
    }
    return '${b.toString()} ກີບ';
  }

  Widget _infoRow(String left, String right, {bool alignRight = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(
            child: Text(left, style: const TextStyle(color: Colors.black54)),
          ),
          Text(
            right,
            style: const TextStyle(fontWeight: FontWeight.w700),
            textAlign: alignRight ? TextAlign.right : TextAlign.left,
          ),
        ],
      ),
    );
  }

  Widget _receiptLinesTable(List<CartLine> lines) {
    TextStyle head = const TextStyle(
      fontWeight: FontWeight.w700,
      color: Colors.black87,
    );
    TextStyle cell = const TextStyle(color: Colors.black87);

    Widget h(String t, {TextAlign align = TextAlign.left}) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      child: Text(t, style: head, textAlign: align),
    );

    Widget c(String t, {TextAlign align = TextAlign.left}) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      child: Text(t, style: cell, textAlign: align),
    );

    return Table(
      // ✅ เส้นคั่นระหว่างแถว
      border: TableBorder(
        horizontalInside: BorderSide(
          color: Colors.black.withOpacity(0.08),
          width: 1,
        ),
      ),
      columnWidths: const {
        0: FlexColumnWidth(3), // รายการ
        1: FlexColumnWidth(1.1), // จำนวน
        2: FlexColumnWidth(1.4), // ราคา
        3: FlexColumnWidth(1.6), // รวมย่อย
      },
      children: [
        // หัวตาราง
        TableRow(
          decoration: const BoxDecoration(color: Color(0xFFF6F8FA)),
          children: [
            h('ລາຍການ'),
            h('ຈ/ນ', align: TextAlign.center),
            h('ລາຄາ', align: TextAlign.right),
            h('ລາຄາລວມ', align: TextAlign.right),
          ],
        ),
        // แถวข้อมูล
        ...lines.map(
          (e) => TableRow(
            children: [
              c(e.item.name),
              c('${e.qty}', align: TextAlign.center),
              c(_num(e.item.price), align: TextAlign.right), // ไม่ต่อ “ກີບ”
              c(_num(e.total), align: TextAlign.right), // ไม่ต่อ “ກີບ”
            ],
          ),
        ),
      ],
    );
  }

  Widget _amountLine(
    String label,
    String value, {
    bool bold = false,
    double labelSize = 14, // 👈 ปรับได้
    double valueSize = 14,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: Colors.black87,
                fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: valueSize,
              fontWeight: bold ? FontWeight.w800 : FontWeight.w700,
              color: bold ? const Color(0xFF117AAC) : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
