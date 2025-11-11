import 'package:delivery_app/features/menu/menu_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import 'package:provider/provider.dart';
import 'cart_controller.dart';

class AddToCartSheet extends StatefulWidget {
  const AddToCartSheet({super.key, required this.item});
  final MenuItem item;

  /// เรียกใช้แบบสะดวก
  static Future<void> show(BuildContext context, MenuItem item) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent, // ให้เห็นมุมโค้งชัด
      builder: (_) => AddToCartSheet(item: item),
    );
  }

  @override
  State<AddToCartSheet> createState() => _AddToCartSheetState();
}

class _AddToCartSheetState extends State<AddToCartSheet> {
  static const primary = Color(0xFF117AAC);

  int qty = 1;
  String serveMode = 'dine_in'; // dine_in | take_away

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottom),
      child: SafeArea(
        top: false,
        child: Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            // margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x26000000),
                  blurRadius: 14,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // header
                Row(
                  children: [
                    const Icon(MdiIcons.cartVariant, color: primary),
                    const SizedBox(width: 8),
                    const Text(
                      'ກະຕ່າ',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(MdiIcons.trashCanOutline),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // สินค้า + ตัวเพิ่ม/ลด
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        widget.item.image,
                        width: 120,
                        height: 90,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.item.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            widget.item.subtitle,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black54,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _kip(widget.item.price),
                            style: const TextStyle(
                              fontSize: 14,
                              color: primary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    _QtyStepper(
                      qty: qty,
                      onChanged: (v) => setState(() => qty = v),
                    ),
                  ],
                ),

                const SizedBox(height: 16),
                // เส้นคั่นบาง ๆ
                const Divider(height: 1, color: Color(0x1F000000)),
                const SizedBox(height: 12),

                // โหมดเสิร์ฟ
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'ປະເພດການສັ່ງ',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.black,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _radio(
                      label: 'ກິນທີ່ຮ້ານ',
                      value: 'dine_in',
                      groupValue: serveMode,
                      onChanged: (v) => setState(() => serveMode = v!),
                    ),
                    const SizedBox(width: 12),
                    _radio(
                      label: 'ກັບບ້ານ',
                      value: 'take_away',
                      groupValue: serveMode,
                      onChanged: (v) => setState(() => serveMode = v!),
                    ),
                  ],
                ),

                const SizedBox(height: 16),
                // ปุ่มยืนยัน
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: qty <= 0
                        ? null
                        : () {
                            context.read<CartController>().addMany(
                              widget.item,
                              qty,
                            );
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'ເພີ່ມ ${widget.item.name} x$qty ລົງກະຕ່າແລ້ວ',
                                ),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          },
                    style: FilledButton.styleFrom(
                      backgroundColor: primary,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text(
                      'ເພີ່ມເຂົ້າກະຕ່າ',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _radio({
    required String label,
    required String value,
    required String groupValue,
    required ValueChanged<String?> onChanged,
  }) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () => onChanged(value),
        child: Row(
          children: [
            Radio<String>(
              value: value,
              groupValue: groupValue,
              activeColor: primary,
              onChanged: onChanged,
            ),
            Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
          ],
        ),
      ),
    );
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

class _QtyStepper extends StatelessWidget {
  const _QtyStepper({required this.qty, required this.onChanged});
  final int qty;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF117AAC);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _squareBtn(
          icon: Icons.remove,
          onTap: () => onChanged(qty > 1 ? qty - 1 : 1),
        ),
        Container(
          width: 32,
          alignment: Alignment.center,
          child: Text(
            '$qty',
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          ),
        ),
        _squareBtn(
          icon: Icons.add,
          color: primary,
          fg: Colors.white,
          onTap: () => onChanged(qty + 1),
        ),
      ],
    );
  }

  Widget _squareBtn({
    required IconData icon,
    Color? color,
    Color? fg,
    required VoidCallback onTap,
  }) {
    return Material(
      color: color ?? const Color(0xFFEFF3F6),
      borderRadius: BorderRadius.circular(6),
      child: InkWell(
        borderRadius: BorderRadius.circular(6),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Icon(icon, size: 16, color: fg ?? Colors.black87),
        ),
      ),
    );
  }
}
