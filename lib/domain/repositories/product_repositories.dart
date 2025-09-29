import 'package:dartz/dartz.dart';
import 'package:main_flu/core/error/failure.dart';
import 'package:main_flu/domain/entities/product_entities.dart';

abstract class ProductRepositories {
Future<Either <Failure , List<ProductEntities>>>getProducts();
}