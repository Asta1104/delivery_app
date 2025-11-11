import 'package:delivery_app/features/menu/menu_category.dart';
import 'package:delivery_app/features/menu/menu_item.dart';
import 'package:delivery_app/features/home/models/store.dart';

const demoStores = [
  Store(
    id: '1',
    name: 'ຮ້ານ LJ Burger ສາຂາເທດສະຫນາ',
    image: 'assets/images/menu1.png',
    openUntil: '22:00',
    area: 'ບ້ານທົ່ງຂັນຄຳ ເມືອງໄຊທານີ ນະຄອນຫຼວງວຽງຈັນ',
    categories: [
      MenuCategory(
        id: 'c1',
        name: 'ເມນູແນະນຳ',
        items: [
          MenuItem(
            id: 'm1',
            name: 'ເຂົ້າຜັດໝູ່',
            subtitle: 'ຈານໃຫຍ່',
            price: 80000,
            image: 'assets/images/menu2.png',
            sold: 500,
          ),
          MenuItem(
            id: 'm2',
            name: 'ທອດມັນຝຮັ່ງ',
            subtitle: 'ຈານໃຫຍ່',
            price: 80000,
            image: 'assets/images/menu1.png',
            sold: 530,
          ),
          MenuItem(
            id: 'm1',
            name: 'ເຂົ້າຜັດໝູ່',
            subtitle: 'ຈານໃຫຍ່',
            price: 80000,
            image: 'assets/images/menu2.png',
            sold: 500,
          ),
          MenuItem(
            id: 'm2',
            name: 'ທອດມັນຝຮັ່ງ',
            subtitle: 'ຈານໃຫຍ່',
            price: 80000,
            image: 'assets/images/menu1.png',
            sold: 530,
          ),
          MenuItem(
            id: 'm1',
            name: 'ເຂົ້າຜັດໝູ່',
            subtitle: 'ຈານໃຫຍ່',
            price: 80000,
            image: 'assets/images/menu2.png',
            sold: 500,
          ),
          MenuItem(
            id: 'm2',
            name: 'ທອດມັນຝຮັ່ງ',
            subtitle: 'ຈານໃຫຍ່',
            price: 80000,
            image: 'assets/images/menu1.png',
            sold: 530,
          ),
        ],
      ),
      MenuCategory(
        id: 'c2',
        name: 'ອາຫານ',
        items: [
          MenuItem(
            id: 'm3',
            name: 'ເຂົ້າຜັດ',
            subtitle: 'ຈານໃຫຍ່',
            price: 80000,
            image: 'assets/images/menu2.png',
            sold: 600,
          ),
        ],
      ),
      MenuCategory(
        id: 'c3',
        name: 'ເຄື່ອງດື່ມ',
        items: [
          MenuItem(
            id: 'm4',
            name: 'ແປັບຊີ',
            subtitle: 'ນ້ຳ',
            price: 30000,
            image: 'assets/images/menu1.png',
            sold: 420,
          ),
          MenuItem(
            id: 'f1',
            name: 'Beer Heineken',
            subtitle: 'ຈຳນວນ: 8',
            image: 'assets/images/beer.png',
            price: 50000,
          ),
          MenuItem(
            id: 'f2',
            name: 'ເຫຼົ້າ Johnnie Walker',
            subtitle: 'ຈຳນວນ: 1',
            image: 'assets/images/jw.png',
            price: 1400000,
          ),
          MenuItem(
            id: 'f3',
            name: 'ເສັ້ນຜັດຫູ່',
            subtitle: 'ຈາກໃຫຍ່',
            image: 'assets/images/menu2.png',

            price: 80000,
          ),
          MenuItem(
            id: 'f4',
            name: 'ຫຼອດມັນຝຣັ່ງ',
            subtitle: 'ຈາກໃຫຍ່',
            image: 'assets/images/french_fries.png',
            price: 60000,
          ),
        ],
      ),
      MenuCategory(id: 'c4', name: 'ຂອງຫວານ', items: []),
    ],
  ),
  Store(
    id: '2',
    name: 'ຮ້ານເຂົ້າຜັດ ຈານດ່ວນ',
    image: 'assets/images/menu2.png',
    openUntil: '22:00',
    area: 'ບ້ານທົ່ງຂັນຄຳ ເມືອງໄຊທານີ, ນະຄອນຫຼວງວຽງຈັນ',
    categories: [
      MenuCategory(id: 'd1', name: 'ເມນູແນະນຳ', items: []),
      MenuCategory(id: 'd2', name: 'ອາຫານ', items: []),
      MenuCategory(id: 'd3', name: 'ເຄື່ອງດື່ມ', items: []),
      MenuCategory(id: 'd4', name: 'ຂອງຫວານ', items: []),
    ],
  ),
  Store(
    id: '3',
    name: 'ຮ້ານ Burger Offer',
    image: 'assets/images/burger.png',
    openUntil: '22:00',
    area: 'ບ້ານທົ່ງຂັນຄຳ ເມືອງໄຊທານີ, ນະຄອນຫຼວງວຽງຈັນ',
    categories: [
      MenuCategory(id: 'e1', name: 'ເມນູແນະນຳ', items: []),
      MenuCategory(id: 'e2', name: 'ອາຫານ', items: []),
      MenuCategory(id: 'e3', name: 'ເຄື່ອງດື່ມ', items: []),
      MenuCategory(id: 'e4', name: 'ຂອງຫວານ', items: []),
    ],
  ),
];
