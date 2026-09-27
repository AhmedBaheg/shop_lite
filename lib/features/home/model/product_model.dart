class ProductModel {
  final int? id;
  final String? title;
  final String? description;
  final String? category;
  final double? price;
  final double? discountPercentage;
  final double? rating;
  final int? stock;
  final String? brand;
  final List<String>? images;
  final String? thumbnail;
  final List? reviews;

  ProductModel({
     this.id,
     this.title,
     this.description,
     this.category,
     this.price,
     this.discountPercentage,
     this.rating,
     this.stock,
     this.brand,
     this.images,
     this.thumbnail,
    this.reviews,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      category: json['category'],
      price: (json['price'] as num).toDouble(),
      discountPercentage:
      (json['discountPercentage'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      stock: json['stock'],
      brand: json['brand'] ?? '',
      images: List<String>.from(json['images']),
      thumbnail: json['thumbnail'],
      reviews: json['reviews'],

    );
  }
}