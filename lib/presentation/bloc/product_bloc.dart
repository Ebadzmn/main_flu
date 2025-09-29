import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:main_flu/core/error/failure.dart';
import 'package:main_flu/domain/entities/product_entities.dart';
import 'package:main_flu/domain/usecase/product_usecase.dart';

part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductUsecase productUsecase;
  ProductBloc({required this.productUsecase}) : super(ProductInitial()) {
    on<FetchProductEvent>((event, emit) async {
      emit(ProductLoading());
      final result = await productUsecase();
      result.fold(
        (failure) => emit(ProductError('Error')), (products)  => emit(LoadProduct(products))
      );
    });
  }
}
