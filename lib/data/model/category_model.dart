
import 'package:main_flu/domain/entities/category_entities.dart';

class CategoryModel extends CategoryEntites{
  CategoryModel({required super.name, required super.category_image});

  factory CategoryModel.fromJson(Map<String , dynamic> json) {
    return CategoryModel(name: json['name'], category_image: json['category_image']);
  }
  Map<String , dynamic> toJson() {
    return {
      'name' : name,
      'category_image': category_image
    };
  }
}