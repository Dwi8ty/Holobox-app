import 'package:cloud_firestore/cloud_firestore.dart';

class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final double rating;
  final int reviewCount;
  final int satisfiedPercentage;
  final int availableStock;
  final String deliveryDate;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.rating,
    required this.reviewCount,
    required this.satisfiedPercentage,
    required this.availableStock,
    required this.deliveryDate,
  });

  /// Firestore -> Product
  factory Product.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? {};

    double toDouble(dynamic v) =>
        v is int ? v.toDouble() : (v as num?)?.toDouble() ?? 0.0;

    int toInt(dynamic v) => (v as num?)?.toInt() ?? 0;

    return Product(
      id: doc.id,
      name: (data['name'] ?? '') as String,
      description: (data['description'] ?? '') as String,
      price: toDouble(data['price']),
      imageUrl: (data['imageUrl'] ?? '') as String,
      rating: toDouble(data['rating']),
      reviewCount: toInt(data['reviewCount']),
      satisfiedPercentage: toInt(data['satisfiedPercentage']),
      availableStock: toInt(data['availableStock']),
      deliveryDate: (data['deliveryDate'] ?? '') as String,
    );
  }

  Product copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? imageUrl,
    double? rating,
    int? reviewCount,
    int? satisfiedPercentage,
    int? availableStock,
    String? deliveryDate,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      satisfiedPercentage: satisfiedPercentage ?? this.satisfiedPercentage,
      availableStock: availableStock ?? this.availableStock,
      deliveryDate: deliveryDate ?? this.deliveryDate,
    );
  }

  // Helper getters for compatibility (kept from your original model)
  double get originalPrice => price * 1.2; // Assuming 20% discount
  int get discountPercentage => 20;
  String get category => 'Electronics';
  bool get isFlashSale => true;
}
