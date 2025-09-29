part of 'onboard_bloc.dart';

abstract class OnboardState extends Equatable {
  const OnboardState();
  
  @override
  List<Object?> get props => [];
}

final class OnboardInitial extends OnboardState {}
final class OnboardLoading extends OnboardState {}
final class OnboardError extends OnboardState {
  final String message;

  OnboardError({required this.message});

    @override
  List<Object?> get props => [message];
}

 final class OnboardLoad extends OnboardState {
  final List<OnboardEntities> data;
  final int currentPage;
  final List<int?> selectedOptions;


  OnboardLoad({required this.data,this.currentPage = 0 , required this.selectedOptions,} );

  OnboardLoad copyWith({
    List<OnboardEntities>? data,
    int? currentPage,
    List<int?>? selectedOptions
  }) {
    return OnboardLoad(
      data : data ?? this.data,
      selectedOptions : selectedOptions ?? this.selectedOptions,
      currentPage: currentPage ?? this.currentPage
    );
  }



    @override
  List<Object?> get props => [data, currentPage, List.from(selectedOptions)];

}
