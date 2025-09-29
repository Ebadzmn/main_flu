import 'package:dartz/dartz.dart';
import 'package:main_flu/core/error/failure.dart';
import 'package:main_flu/data/local_data_source/onboard_local_data.dart';
import 'package:main_flu/domain/entities/onboard_entities.dart';
import 'package:main_flu/domain/repositories/onboard_repositories.dart';

class OnboardRepositoriesImpl implements OnboardRepositories{
  @override
  Future<Either<Failure, List<OnboardEntities>>> getOnboard() async {
    try {
      final result = await OnboardLocalData.getOnboard();
      return Right(result);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  } 

}