import 'package:dartz/dartz.dart';
import 'package:main_flu/core/error/failure.dart';
import 'package:main_flu/domain/entities/product_entities.dart';
import 'package:main_flu/domain/repositories/product_repositories.dart';

class ProductUsecase {
  final ProductRepositories repositories;

  ProductUsecase(this.repositories);
  Future<Either <Failure , List <ProductEntities>>> call () {
    return repositories.getProducts();
  }
  }
