import 'package:dartz/dartz.dart';
import 'package:main_flu/core/error/failure.dart';
import 'package:main_flu/domain/entities/onboard_entities.dart';

abstract class OnboardRepositories {
  Future <Either <Failure , List <OnboardEntities>>> getOnboard();
}