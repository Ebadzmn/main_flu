import 'package:equatable/equatable.dart';

class Failure extends Equatable{
  final String message;

  Failure(this.message);
  @override
  // TODO: implement props
  List<Object?> get props => [message];
}

class CacheFailure extends Failure {
  CacheFailure(super.message);

}