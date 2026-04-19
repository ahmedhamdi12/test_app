class CategoryResponse {
  final CategoryData? data;
  final String message;
  final int statusCode;
  final bool success;

  CategoryResponse({
    this.data,
    required this.message,
    required this.statusCode,
    required this.success,
  });

  factory CategoryResponse.fromJson(Map<String, dynamic> json) {
    return CategoryResponse(
      data: json['data'] != null ? CategoryData.fromJson(json['data']) : null,
      message: json['message'],
      statusCode: json['statusCode'],
      success: json['success'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "data": data?.toJson(),
      "message": message,
      "statusCode": statusCode,
      "success": success,
    };
  }
}

class CategoryData {
  final List<Category> categories;
  final bool? hasNextPage;
  final bool? hasPrevPage;
  final int? limit;
  final int? nextPage;
  final int? page;
  final int? prevPage;
  final int? serialNumberStartFrom;
  final int? totalCategories;
  final int? totalPages;

  CategoryData({
    required this.categories,
    required this.hasNextPage,
    required this.hasPrevPage,
    required this.limit,
    required this.nextPage,
    required this.page,
    this.prevPage,
    required this.serialNumberStartFrom,
    required this.totalCategories,
    required this.totalPages,
  });

  factory CategoryData.fromJson(Map<String, dynamic> json) {
    return CategoryData(
      categories: (json['categories'] as List)
          .map((e) => Category.fromJson(e))
          .toList(),
      hasNextPage: json['hasNextPage'],
      hasPrevPage: json['hasPrevPage'],
      limit: json['limit'],
      nextPage: json['nextPage'],
      page: json['page'],
      prevPage: json['prevPage'],
      serialNumberStartFrom: json['serialNumberStartFrom'],
      totalCategories: json['totalCategories'],
      totalPages: json['totalPages'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "categories": categories.map((e) => e.toJson()).toList(),
      "hasNextPage": hasNextPage,
      "hasPrevPage": hasPrevPage,
      "limit": limit,
      "nextPage": nextPage,
      "page": page,
      "prevPage": prevPage,
      "serialNumberStartFrom": serialNumberStartFrom,
      "totalCategories": totalCategories,
      "totalPages": totalPages,
    };
  }
}

class Category {
  final String id;
  final String name;
  final String owner;
  final String createdAt;
  final String updatedAt;
  final int v;

  Category({
    required this.id,
    required this.name,
    required this.owner,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['_id'],
      name: json['name'],
      owner: json['owner'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      v: json['__v'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "name": name,
      "owner": owner,
      "createdAt": createdAt,
      "updatedAt": updatedAt,
      "__v": v,
    };
  }
}
