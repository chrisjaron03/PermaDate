import 'package:equatable/equatable.dart';
import 'package:camera/camera.dart';

abstract class CameraEvent extends Equatable {
  const CameraEvent();

  @override
  List<Object?> get props => [];
}

class InitializeCamera extends CameraEvent {}

class StartRecording extends CameraEvent {}

class StopRecording extends CameraEvent {}

class UploadVideo extends CameraEvent {
  final XFile videoFile;

  const UploadVideo(this.videoFile);

  @override
  List<Object?> get props => [videoFile];
}
