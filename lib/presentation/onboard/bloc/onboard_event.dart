part of 'onboard_bloc.dart';

abstract class OnboardEvent extends Equatable {
  const OnboardEvent();

  @override
  List<Object> get props => [];
}

class FetchOnboardEvent extends OnboardEvent{}
class PageChangedEvent extends OnboardEvent{
  final int pageIndex;


  PageChangedEvent(this.pageIndex);

    @override
  List<Object> get props => [pageIndex];

}

class OptionSelectedEvent extends OnboardEvent{
  final int selectedIndex;
  final int pageIndex;

  OptionSelectedEvent(this.selectedIndex, this.pageIndex);

  
    @override
  List<Object> get props => [selectedIndex,pageIndex];
}
