class UmkmProduct {
  final String id;
  final String name;
  final String category;
  final int price;
  final String description;
  final String imageUrl;

  UmkmProduct({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.description,
    required this.imageUrl,
  });

  UmkmProduct copyWith({
    String? id,
    String? name,
    String? category,
    int? price,
    String? description,
    String? imageUrl,
  }) {
    return UmkmProduct(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      price: price ?? this.price,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}