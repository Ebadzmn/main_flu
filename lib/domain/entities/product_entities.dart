import 'package:main_flu/domain/entities/category_entities.dart';

class ProductEntities {
  final int id;
  final String name;
  final String product_image;
  final String price;
  final String sku;
  final String details;
  final List<String> tags;
  final CategoryEntites category;

  ProductEntities({required this.id, required this.name, required this.product_image, required this.price, required this.sku, required this.details, required this.tags, required this.category});
}