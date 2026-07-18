import 'package:dio/dio.dart';

class products_model {
  List<Items>? items;
  int? page;
  int? pageSize;
  int? totalCount;
  bool? hasNextPage;
  bool? hasPreviousPage;

  products_model({
    this.items,
    this.page,
    this.pageSize,
    this.totalCount,
    this.hasNextPage,
    this.hasPreviousPage,
  });

  products_model.fromJson(Map<String, dynamic> json) {
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(Items.fromJson(v));
      });
    }
    // تحويل آمن للأرقام الصحيحة
    page = (json['page'] as num?)?.toInt();
    pageSize = (json['pageSize'] as num?)?.toInt();
    totalCount = (json['totalCount'] as num?)?.toInt();
    hasNextPage = json['hasNextPage'];
    hasPreviousPage = json['hasPreviousPage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (items != null) {
      data['items'] = items!.map((v) => v.toJson()).toList();
    }
    data['page'] = page;
    data['pageSize'] = pageSize;
    data['totalCount'] = totalCount;
    data['hasNextPage'] = hasNextPage;
    data['hasPreviousPage'] = hasPreviousPage;
    return data;
  }
}

class Items {
  String? id;
  String? productCode;
  String? name;
  String? description;
  String? arabicName;
  String? arabicDescription;
  String? coverPictureUrl;
  List<dynamic>? productPictures;
  int? price;
  int? stock;
  double? weight;
  String? color;
  double? rating;
  int? reviewsCount;
  int? discountPercentage;
  String? sellerId;
  List<String>? categories;

  Items({
    this.id,
    this.productCode,
    this.name,
    this.description,
    this.arabicName,
    this.arabicDescription,
    this.coverPictureUrl,
    this.productPictures,
    this.price,
    this.stock,
    this.weight,
    this.color,
    this.rating,
    this.reviewsCount,
    this.discountPercentage,
    this.sellerId,
    this.categories,
  });

  Items.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    productCode = json['productCode'];
    name = json['name'];
    description = json['description'];
    arabicName = json['arabicName'];
    arabicDescription = json['arabicDescription'];
    coverPictureUrl = json['coverPictureUrl'];
    productPictures = json['productPictures'];
    
    // استخدام (as num?)?.toInt() بيضمن إن لو القيمة double تتحول لـ int من غير error
    price = (json['price'] as num?)?.toInt();
    stock = (json['stock'] as num?)?.toInt();
    weight = (json['weight'] as num?)?.toDouble();
    color = json['color'];
    rating = (json['rating'] as num?)?.toDouble();
    reviewsCount = (json['reviewsCount'] as num?)?.toInt();
    discountPercentage = (json['discountPercentage'] as num?)?.toInt();

    sellerId = json['sellerId'];
    categories = json['categories']?.cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['productCode'] = productCode;
    data['name'] = name;
    data['description'] = description;
    data['arabicName'] = arabicName;
    data['arabicDescription'] = arabicDescription;
    data['coverPictureUrl'] = coverPictureUrl;
    data['productPictures'] = productPictures;
    data['price'] = price;
    data['stock'] = stock;
    data['weight'] = weight;
    data['color'] = color;
    data['rating'] = rating;
    data['reviewsCount'] = reviewsCount;
    data['discountPercentage'] = discountPercentage;
    data['sellerId'] = sellerId;
    data['categories'] = categories;
    return data;
  }
}
