class MenuItem {
  const MenuItem({
    required this.id,
    required this.slug,
    required this.name,
    required this.description,
    required this.price,
    required this.category,
    required this.available,
  });

  factory MenuItem.fromJson(Map<String, dynamic> json) => MenuItem(
    id: json['id'] as String,
    slug: json['slug'] as String,
    name: json['name'] as String,
    description: json['description'] as String,
    price: (json['price'] as num).toDouble(),
    category: json['category'] as String,
    available: json['available'] as bool,
  );

  final String id;
  final String slug;
  final String name;
  final String description;
  final double price;
  final String category;
  final bool available;
}
