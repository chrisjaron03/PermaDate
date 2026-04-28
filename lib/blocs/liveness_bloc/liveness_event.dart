import 'package:equatable/equatable.dart';
import 'package:camera/camera.dart';

abstract class LivenessEvent extends Equatable {
  const LivenessEvent();

  @override
  List<Object?> get props => [];
}

class StartLivenessCheck extends LivenessEvent {}

class ProcessFrame extends LivenessEvent {
  final XFile image;

  const ProcessFrame(this.image);

  @override
  List<Object?> get props => [image];
}
