import 'package:flutter/material.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';

class BottomNav extends StatelessWidget {
  final int currentIndex; // ✅ รับค่าจาก HomePage
  final ValueChanged<int> onTap; // ✅ callback กลับไปให้ HomePage

  const BottomNav({super.key, required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    const activeColor = Color.fromARGB(255, 17, 122, 172);
    const inactiveColor = Colors.grey;

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(
            color: Color(0xFFE6E6E6), // สีเทาอ่อนเหมือนในตัวอย่าง
            width: 3,
          ),
        ),
      ),
      child: NavigationBarTheme(
        data: NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: Colors.transparent,
          labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>((states) {
            if (states.contains(WidgetState.selected)) {
              return const TextStyle(
                color: activeColor,
                fontWeight: FontWeight.w700,
              );
            }
            return const TextStyle(
              color: inactiveColor,
              fontWeight: FontWeight.w500,
            );
          }),
        ),
        child: NavigationBar(
          height: 68,
          selectedIndex: currentIndex, // ✅ ใช้ค่าจากข้างนอก
          onDestinationSelected: onTap, // ✅ ส่ง callback ออกไป
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          destinations: [
            _navItem(
              icon: MdiIcons.storefront,
              label: 'ຫນ້າຫຼັກ',
              isActive: currentIndex == 0,
            ),
            _navItem(
              icon: MdiIcons.clipboardText,
              label: 'ອໍເດີ້',
              isActive: currentIndex == 1,
            ),
            _navItem(
              icon: MdiIcons.music,
              label: 'ຂໍເພງ',
              isActive: currentIndex == 2,
            ),
          ],
        ),
      ),
    );
  }

  NavigationDestination _navItem({
    required IconData icon,
    required String label,
    required bool isActive,
  }) {
    const activeColor = Color.fromARGB(255, 17, 122, 172);
    const inactiveColor = Colors.grey;
    return NavigationDestination(
      icon: Icon(icon, color: isActive ? activeColor : inactiveColor),
      label: label,
    );
  }
}
