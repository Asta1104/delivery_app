import 'package:delivery_app/features/menu/menu_list.dart';
import 'package:delivery_app/features/menu/cover_header.dart';
import 'package:delivery_app/features/home/models/store.dart';
import 'package:flutter/material.dart';


class StoreDetailPage extends StatefulWidget {
  final Store store;
  const StoreDetailPage({super.key, required this.store});

  @override
  State<StoreDetailPage> createState() => _StoreDetailPageState();
}

class _StoreDetailPageState extends State<StoreDetailPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tc;

  @override
  void initState() {
    super.initState();
    _tc = TabController(length: widget.store.categories.length, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    final store = widget.store;
    const primary = Color(0xFF117AAC);

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Cover + ชื่อร้าน  
          CoverHeader(store: store),
          const SizedBox(height: 12),

          // Tabs
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: TabBar(
              controller: _tc,
              isScrollable: false,
              labelColor: primary,
              unselectedLabelColor: Colors.black54,
              labelStyle: const TextStyle(fontWeight: FontWeight.w700),
              indicator: const UnderlineTabIndicator(
              borderSide: BorderSide(width: 3, color: Color(0xFF117AAC)),
              insets: EdgeInsets.symmetric(horizontal: 16),
              ),
              tabs: [
                for (final c in store.categories) Tab(text: c.name),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // Tab views: รายการเมนู
          SizedBox(
            height: 550, // ปรับให้พอดีกับหน้าคุณ
            child: TabBarView(
              controller: _tc,
              children: [
                for (final c in store.categories)
                  MenuList(items: c.items),
              ],
            ),
          ),
          // ... ส่วนรายละเอียด/แท็บเมนูต่อ
        ],
      ),
    );
  }
}


