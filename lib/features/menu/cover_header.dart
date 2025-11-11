import 'package:flutter/material.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';
import '../home/models/store.dart';

class CoverHeader extends StatelessWidget {
  const CoverHeader({super.key, required this.store});
  final Store store;

  static const primary = Color(0xFF117AAC);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            // 1) รูป cover
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.asset(
                store.image,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),

            // 2) ไล่เงาด้านล่างให้ตัวหนังสืออ่านง่าย
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black45],
                  ),
                ),
              ),
            ),

            // 3) ปุ่มลอย (ซ้าย: back / ขวา: ใบเสร็จ + ตะกร้า)
            SafeArea(
              top: true,
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _fab(
                      icon: Icons.arrow_back_ios_new,
                      onTap: () => Navigator.pop(context),
                    ),
                    Row(
                      children: [
                        _fab(icon: MdiIcons.clipboardText, onTap: () {}),
                        const SizedBox(width: 10),
                        Stack(
                          clipBehavior: Clip.none,
                          children: [
                            _fab(icon: MdiIcons.cartVariant, onTap: () {}),
                            Positioned(top: -2, right: -2, child: _badge('4')),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // 4) การ์ดข้อมูล "ลอยทับ" ขอบล่างของรูป
            Positioned(
              left: 16,
              right: 16,
              bottom: -50, // ยื่นออกมาจากรูป
              child: Material(
                color: Colors.white,
                elevation: 6,
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              store.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8F3FA),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: const Text(
                              'ໂຕະ A01',
                              style: TextStyle(
                                color: primary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: const [
                          Text(
                            'ລາຄາເລີ່ມຕົ້ນ 35,000 ກີບ',
                            style: TextStyle(
                              color: Colors.black54,
                              fontSize: 14,
                            ),
                          ),
                          Spacer(), // ดันของถัดไปไปชิดขวา
                          Icon(Icons.schedule, size: 20, color: primary),
                          SizedBox(width: 6),
                          Text(
                            'ປິດ 22:00',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),

        // 5) กันเนื้อหาถัดไปไม่ชนการ์ด
        const SizedBox(height: 48),
      ],
    );
  }

  // ปุ่มกลมพื้นขาว + เงา
  Widget _fab({required IconData icon, VoidCallback? onTap}) {
    return Material(
      color: Colors.white,
      elevation: 6,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(5),
          child: Icon(icon, color: primary, size: 30),
        ),
      ),
    );
  }

  // ป้ายจำนวนในตะกร้า
  Widget _badge(String t) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: Text(
        t,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
