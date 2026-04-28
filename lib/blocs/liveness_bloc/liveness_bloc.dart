import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/mlkit_face_service.dart';
import '../../services/cloudflare_api_service.dart';
import 'liveness_event.dart';
import 'liveness_state.dart';

class LivenessBloc extends Bloc<LivenessEvent, LivenessState> {
  final MLKitFaceService faceService;
  final CloudflareApiService apiService;

  LivenessBloc(this.faceService, this.apiService) : super(LivenessInitial()) {
    on<StartLivenessCheck>((event, emit) => emit(LivenessProcessing()));
    on<ProcessFrame>(_onProcessFrame);
  }

  Future<void> _onProcessFrame(ProcessFrame event, Emitter<LivenessState> emit) async {
    emit(LivenessProcessing());
    try {
      final file = File(event.image.path);
      final face = await faceService.detectFace(file);

      if (face == null) {
        emit(LivenessFailure("No face detected"));
        return;
      }

      final hash = faceService.extractGeometricHash(face);
      if (hash == null) {
        emit(LivenessFailure("Could not extract facial features"));
        return;
      }

      await apiService.submitLiveness(hash);
      emit(LivenessSuccess(hash));
    } catch (e) {
      emit(LivenessFailure("Liveness check failed: \$e"));
    }
  }
}
