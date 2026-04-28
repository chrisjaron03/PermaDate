import 'package:equatable/equatable.dart';

abstract class LivenessState extends Equatable {
  const LivenessState();

  @override
  List<Object?> get props => [];
}

class LivenessInitial extends LivenessState {}

class LivenessProcessing extends LivenessState {}

class LivenessSuccess extends LivenessState {
  final Map<String, double> hash;

  const LivenessSuccess(this.hash);

  @override
  List<Object?> get props => [hash];
}

class LivenessFailure extends LivenessState {
  final String reason;

  const LivenessFailure(this.reason);

  @override
  List<Object?> get props => [reason];
}
