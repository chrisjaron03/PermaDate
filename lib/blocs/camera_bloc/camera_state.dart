import 'package:equatable/equatable.dart';
import 'package:camera/camera.dart';

abstract class CameraState extends Equatable {
  const CameraState();

  @override
  List<Object?> get props => [];
}

class CameraInitial extends CameraState {}

class CameraReady extends CameraState {
  final CameraController controller;

  const CameraReady(this.controller);

  @override
  List<Object?> get props => [controller];
}

class CameraRecording extends CameraState {
  final CameraController controller;

  const CameraRecording(this.controller);

  @override
  List<Object?> get props => [controller];
}

class CameraUploading extends CameraState {}

class CameraSuccess extends CameraState {}

class CameraError extends CameraState {
  final String message;

  const CameraError(this.message);

  @override
  List<Object?> get props => [message];
}
