import 'package:get_it/get_it.dart';
import 'package:main_flu/data/repositories/onboard_repositories_impl.dart';
import 'package:main_flu/data/repositories/product_repositories_impl.dart';
import 'package:main_flu/domain/repositories/onboard_repositories.dart';
import 'package:main_flu/domain/repositories/product_repositories.dart';
import 'package:main_flu/domain/usecase/onboard_usecase.dart';
import 'package:main_flu/domain/usecase/product_usecase.dart';
import 'package:main_flu/presentation/bloc/product_bloc.dart';
import 'package:main_flu/presentation/onboard/bloc/onboard_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerFactory(() => ProductBloc(productUsecase: sl()));
  sl.registerFactory(() => OnboardBloc(onboardUsecase: sl()));
  sl.registerLazySingleton(() => ProductUsecase(sl()));
  sl.registerLazySingleton(() => OnboardUsecase(sl()));
  sl.registerLazySingleton<OnboardRepositories>(() => OnboardRepositoriesImpl());
}