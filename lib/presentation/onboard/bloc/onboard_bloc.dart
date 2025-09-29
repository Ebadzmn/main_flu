import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:main_flu/core/error/failure.dart';
import 'package:main_flu/domain/entities/onboard_entities.dart';
import 'package:main_flu/domain/usecase/onboard_usecase.dart';

part 'onboard_event.dart';
part 'onboard_state.dart';

class OnboardBloc extends Bloc<OnboardEvent, OnboardState> {
  final OnboardUsecase onboardUsecase;
  OnboardBloc({required this.onboardUsecase}) : super(OnboardInitial()) {
    on<FetchOnboardEvent>((event, emit) async {
      final result = await onboardUsecase();
      result.fold((Failure) => emit(OnboardError(message: 'Error')), 
      (onboards) => emit(OnboardLoad(data: onboards, selectedOptions: List<int?>.filled(onboards.length , null),))
      );
    });
    on<PageChangedEvent> ((event, emit) {
      if (state is OnboardLoad) {
        final currentState = state as OnboardLoad;
        emit(currentState.copyWith(currentPage: event.pageIndex));
      }
    },);

on<OptionSelectedEvent>((event, emit) {
  if (state is OnboardLoad) {
    final currentState = state as OnboardLoad;
    print('Before update: selectedOptions=${currentState.selectedOptions}, pageIndex=${event.pageIndex}, selectedIndex=${event.selectedIndex}');
    final updateOptions = List<int?>.from(currentState.selectedOptions);
    if (event.pageIndex >= 0 && event.pageIndex < updateOptions.length) {
      updateOptions[event.pageIndex] = event.selectedIndex;
      emit(currentState.copyWith(selectedOptions: updateOptions));
      print('After update: selectedOptions=$updateOptions');
    } else {
      print('Invalid pageIndex: ${event.pageIndex}, selectedOptions length: ${updateOptions.length}');
    }
  }
});
  }
}
