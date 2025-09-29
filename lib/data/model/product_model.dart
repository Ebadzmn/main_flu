import 'package:dartz/dartz.dart';
import 'package:main_flu/data/model/category_model.dart';
import 'package:main_flu/domain/entities/product_entities.dart';

class ProductModel extends ProductEntities{
  ProductModel({required super.id, required super.name, required super.product_image, required super.price, required super.sku, required super.details, required super.tags, required super.category});

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(id: json['id'], name: json['name'], product_image: json['product_image'], price: json['product_json'], sku: json['sku'], details: json['details'], tags: List<String>.from(json['tags']), category: CategoryModel.fromJson(json['category']));
  }
  Map<String , dynamic> toJson() {
    return {
      'id' : id,
      'name':name,
      'product_image':product_image,
      'price':price,
      'sku':sku,
      'details':details,
      'tags':tags,
      'category':(category as CategoryModel).toJson(),
    };
  }
}