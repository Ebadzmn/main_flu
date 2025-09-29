import 'package:dartz/dartz.dart';
import 'package:main_flu/core/error/failure.dart';
import 'package:main_flu/domain/entities/onboard_entities.dart';
import 'package:main_flu/domain/repositories/onboard_repositories.dart';

class OnboardUsecase {
  final OnboardRepositories repositories;

  OnboardUsecase(this.repositories);

  Future <Either <Failure , List<OnboardEntities>>> call () {
    return repositories.getOnboard();
  }
 }