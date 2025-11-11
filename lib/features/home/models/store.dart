import 'package:delivery_app/features/menu/menu_category.dart';

class Store {
  final String id;
  final String name;
  final String image;
  final String openUntil;
  final String area;
  final List<MenuCategory> categories;

  const Store({
    required this.id,
    required this.name,
    required this.image,
    required this.openUntil,
    required this.area,
    this.categories = const [],
  });
}
