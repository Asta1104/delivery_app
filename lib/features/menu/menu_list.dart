import 'package:delivery_app/features/cart/add_to_cart_sheet.dart';
import 'package:delivery_app/features/menu/menu_item.dart';
import 'package:flutter/material.dart';

class MenuList extends StatelessWidget {
  final List<MenuItem> items;
  const MenuList({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF117AAC);

    if (items.isEmpty) {
      return const Center(child: Text('ຍັງບໍ່ມີເມນູໃນຫົວຂໍ້ນີ້'));
    }

    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      itemCount: items.length,
      separatorBuilder: (_, __) => const Divider(
        height: 25,
        indent: 0,
        endIndent: 0,
        color: Color.fromARGB(255, 33, 31, 31),
      ),
      itemBuilder: (context, i) {
        final m = items[i];
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // รูปเมนู
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                m.image,
                width: 120,
                height: 90,
                fit: BoxFit.cover,
                alignment: Alignment.center,
              ),
            ),
            const SizedBox(width: 12),

            // ชื่อ/คำอธิบาย/ราคา
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    m.name,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    m.subtitle,
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _formatKip(m.price),
                    style: const TextStyle(
                      fontSize: 15,
                      color: primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            // ยอดขาย + ปุ่มเพิ่ม
            SizedBox(
              height: 90,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'ຂາຍແລ້ວ ${m.sold}+',
                    style: const TextStyle(fontSize: 12, color: Colors.black45),
                  ),
                  const Spacer(),
                  FilledButton(
                    onPressed: () => AddToCartSheet.show(context, m),
                    
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      minimumSize: const Size(0, 0),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('ເພີ່ມ', style: TextStyle(fontSize: 12)),
                        SizedBox(width: 6),
                        Icon(Icons.add, size: 16),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  String _formatKip(int price) {
    // 80000 -> '80,000 ກີບ'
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
