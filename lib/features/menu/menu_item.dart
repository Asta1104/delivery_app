class MenuItem {
  final String id;
  final String name;
  final String subtitle; // ປະເພດເຂົ້າ
  final int price; // ເກັບເປັນກີບ
  final String image;
  final int sold; //ຍອດສັ່ງແລ້ວ

  const MenuItem({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.price,
    required this.image,
    this.sold = 0,
  });
}
