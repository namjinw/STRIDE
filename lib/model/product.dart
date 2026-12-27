class Product {
  final int id; // 1,
  final String name; // "스피드 러너 프로",
  final int price; // 139000,
  final int stock; // 24,
  final String image;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.stock,
    required this.image,
  }); // "p01.png"

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'],
    name: json['name'],
    price: json['price'],
    stock: json['stock'],
    image: json['image'],
  );
}
