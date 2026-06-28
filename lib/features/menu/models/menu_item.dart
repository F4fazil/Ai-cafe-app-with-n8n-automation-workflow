class MenuItem {
  final int id;
  final String name;
  final double price;
  final String image;
  final bool isFeatured;
  final bool isNew;

  const MenuItem({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.isFeatured,
    required this.isNew,
  });
}
