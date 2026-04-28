import 'package:equatable/equatable.dart';

abstract class DareState extends Equatable {
  const DareState();

  @override
  List<Object?> get props => [];
}

class DareInitial extends DareState {}

class DareSending extends DareState {}

class DareSuccess extends DareState {}

class DareFailure extends DareState {
  final String message;

  const DareFailure(this.message);

  @override
  List<Object?> get props => [message];
}
