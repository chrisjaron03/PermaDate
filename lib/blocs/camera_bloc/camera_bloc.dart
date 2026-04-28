import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:camera/camera.dart';
import 'dart:io';
import 'package:dio/dio.dart';
import '../../services/cloudflare_api_service.dart';
import 'camera_event.dart';
import 'camera_state.dart';

class CameraBloc extends Bloc<CameraEvent, CameraState> {
  final CloudflareApiService apiService;
  CameraController? _controller;

  CameraBloc(this.apiService) : super(CameraInitial()) {
    on<InitializeCamera>(_onInitializeCamera);
    on<StartRecording>(_onStartRecording);
    on<StopRecording>(_onStopRecording);
    on<UploadVideo>(_onUploadVideo);
  }

  Future<void> _onInitializeCamera(InitializeCamera event, Emitter<CameraState> emit) async {
    try {
      final cameras = await availableCameras();
      final frontCamera = cameras.firstWhere(
        (camera) => camera.lensDirection == CameraLensDirection.front,
        orElse: () => cameras.first,
      );

      _controller = CameraController(
        frontCamera,
        ResolutionPreset.medium,
        enableAudio: true,
      );

      await _controller!.initialize();
      emit(CameraReady(_controller!));
    } catch (e) {
      emit(CameraError("Failed to initialize camera: \$e"));
    }
  }

  Future<void> _onStartRecording(StartRecording event, Emitter<CameraState> emit) async {
    if (_controller == null || !_controller!.value.isInitialized) return;
    try {
      await _controller!.startVideoRecording();
      emit(CameraRecording(_controller!));
    } catch (e) {
      emit(CameraError("Failed to start recording: \$e"));
    }
  }

  Future<void> _onStopRecording(StopRecording event, Emitter<CameraState> emit) async {
    if (_controller == null || !_controller!.value.isRecordingVideo) return;
    try {
      final video = await _controller!.stopVideoRecording();
      emit(CameraReady(_controller!)); // Go back to ready to allow playback/review if needed
      add(UploadVideo(video));
    } catch (e) {
      emit(CameraError("Failed to stop recording: \$e"));
    }
  }

  Future<void> _onUploadVideo(UploadVideo event, Emitter<CameraState> emit) async {
    emit(CameraUploading());
    try {
      final file = File(event.videoFile.path);
      final fileSize = await file.length();
      if (fileSize > 4 * 1024 * 1024) {
        emit(CameraError("File too large. Max 4MB."));
        return;
      }

      final uploadUrl = await apiService.getSignedUploadUrl('video/mp4');

      final dio = Dio();
      await dio.put(
        uploadUrl,
        data: file.openRead(),
        options: Options(
          headers: {
            Headers.contentLengthHeader: fileSize,
            Headers.contentTypeHeader: 'video/mp4',
          },
        ),
      );

      emit(CameraSuccess());
      // Re-initialize for next time or navigate away
      add(InitializeCamera());
    } catch (e) {
      emit(CameraError("Upload failed: \$e"));
    }
  }

  @override
  Future<void> close() {
    _controller?.dispose();
    return super.close();
  }
}
