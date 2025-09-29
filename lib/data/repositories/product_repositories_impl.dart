import 'package:dartz/dartz.dart';
import 'package:main_flu/core/error/failure.dart';
import 'package:main_flu/data/local_data_source/product_local_data.dart';
import 'package:main_flu/domain/entities/product_entities.dart';
import 'package:main_flu/domain/repositories/product_repositories.dart';

class ProductRepositoriesImpl implements ProductRepositories{
  @override
  Future<Either <Failure , List<ProductEntities>>> getProducts() async{
    try {
      final result = await ProductLocalData.getProducts();    
      return Right(result);
  } catch (e) {
    return Left(CacheFailure(e.toString()));
    }
  }
}