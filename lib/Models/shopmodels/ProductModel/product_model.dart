class ProductsResponse {
  final int statusCode;
  final ProductsData? data;
  final String message;
  final bool success;

  ProductsResponse({
    required this.statusCode,
    this.data,
    required this.message,
    required this.success,
  });

  factory ProductsResponse.fromJson(Map<String, dynamic> json) {
    return ProductsResponse(
      statusCode: json['statusCode'],
      data: json['data'] != null ? ProductsData.fromJson(json['data']) : null,
      message: json['message'],
      success: json['success'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "statusCode": statusCode,
      "data": data?.toJson(),
      "message": message,
      "success": success,
    };
  }
}

class ProductsData {
  final int page;
  final int limit;
  final int totalPages;
  final bool previousPage;
  final bool nextPage;
  final int totalItems;
  final int currentPageItems;
  final List<Product> products;

  ProductsData({
    required this.page,
    required this.limit,
    required this.totalPages,
    required this.previousPage,
    required this.nextPage,
    required this.totalItems,
    required this.currentPageItems,
    required this.products,
  });

  factory ProductsData.fromJson(Map<String, dynamic> json) {
    return ProductsData(
      page: json['page'],
      limit: json['limit'],
      totalPages: json['totalPages'],
      previousPage: json['previousPage'],
      nextPage: json['nextPage'],
      totalItems: json['totalItems'],
      currentPageItems: json['currentPageItems'],
      products: (json['data'] as List)
          .map((e) => Product.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "page": page,
      "limit": limit,
      "totalPages": totalPages,
      "previousPage": previousPage,
      "nextPage": nextPage,
      "totalItems": totalItems,
      "currentPageItems": currentPageItems,
      "data": products.map((e) => e.toJson()).toList(),
    };
  }
}

class Product {
  final int id;
  final String title;
  final String description;
  final int price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final String brand;
  final String category;
  final String thumbnail;
  final List<String> images;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.brand,
    required this.category,
    required this.thumbnail,
    required this.images,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      price: json['price'],
      discountPercentage: (json['discountPercentage'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      stock: json['stock'],
      brand: json['brand'],
      category: json['category'],
      thumbnail: json['thumbnail'],
      images: List<String>.from(json['images']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "description": description,
      "price": price,
      "discountPercentage": discountPercentage,
      "rating": rating,
      "stock": stock,
      "brand": brand,
      "category": category,
      "thumbnail": thumbnail,
      "images": images,
    };
  }
}