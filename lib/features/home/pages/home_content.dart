import 'package:delivery_app/features/home/models/demo_stores.dart';
import 'package:delivery_app/features/home/widgets/banner_card.dart';
import 'package:delivery_app/features/home/widgets/section_title.dart';
import 'package:delivery_app/features/home/widgets/store_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: BannerCard(),
          ),
        ),
        // ສາມາດເພີ່ມ section ອື່ນໄດ້ຕໍ່ນີ້
        const SliverToBoxAdapter(
          child: Padding(padding: EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: SectionTitle(icon: (MdiIcons.storefrontCheck), title: 'ຮ້ານແນະນຳ'),
          ),
        ),
        SliverList.builder(
          itemCount: demoStores.length,
          itemBuilder: (context, i) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: StoreCard(store: demoStores[i]),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 24)),
      ],
    );
  }
}
