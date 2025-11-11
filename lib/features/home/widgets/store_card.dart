import 'package:delivery_app/features/home/models/store.dart';
import 'package:delivery_app/features/home/pages/store_detail_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_material_design_icons/flutter_material_design_icons.dart';

class StoreCard extends StatelessWidget {
  final Store store;
  const StoreCard({super.key, required this.store});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => StoreDetailPage(store: store)),
        );
      },
      child: Card(
        clipBehavior: Clip.antiAlias,
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'store:${store.id}',
              child: AspectRatio(
                aspectRatio: 15 / 7,
                child: Image.asset(store.image, fit: BoxFit.cover),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    store.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.schedule,
                        size: 20,
                        color: Color.fromARGB(255, 17, 122, 172),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'ປິດ ${store.openUntil}',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),

                  Row(
                    children: [
                      const Icon(
                        (MdiIcons.mapMarkerRadiusOutline),
                        size: 20,
                        color: Color.fromARGB(255, 17, 122, 172),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          store.area,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                      OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color.fromARGB(
                            255,
                            17,
                            122,
                            172,
                          ),
                          side: const BorderSide(
                            color: Color.fromARGB(255, 17, 122, 172),
                            width: 1,
                          ),
                          shape: const StadiumBorder(),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          minimumSize: Size(0, 0),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              "ເບິ່ງແຜນທີ່",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(width: 4),
                            Icon(Icons.arrow_forward, size: 14),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
