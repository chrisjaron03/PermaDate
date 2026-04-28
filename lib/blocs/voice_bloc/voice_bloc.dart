import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/webrtc_service.dart';
import 'voice_event.dart';
import 'voice_state.dart';

class VoiceBloc extends Bloc<VoiceEvent, VoiceState> {
  final WebRTCService webRTCService;

  VoiceBloc(this.webRTCService) : super(VoiceInitial()) {
    on<JoinVoiceRoom>(_onJoinVoiceRoom);
    on<RemoteStreamReceived>(_onRemoteStreamReceived);
    on<LeaveVoiceRoom>(_onLeaveVoiceRoom);
    on<VoiceRoomClosed>(_onVoiceRoomClosed);
  }

  Future<void> _onJoinVoiceRoom(JoinVoiceRoom event, Emitter<VoiceState> emit) async {
    emit(VoiceConnecting());
    try {
      await webRTCService.joinRoom(event.roomId, event.wsUrl, event.token);
      emit(VoiceConnected());
      await webRTCService.createOffer();
    } catch (e) {
      emit(VoiceError("Failed to connect: \$e"));
    }
  }

  void _onRemoteStreamReceived(RemoteStreamReceived event, Emitter<VoiceState> emit) {
    emit(VoiceConnected(remoteStream: event.stream));
  }

  Future<void> _onLeaveVoiceRoom(LeaveVoiceRoom event, Emitter<VoiceState> emit) async {
    await webRTCService.dispose();
    emit(VoiceDisconnected());
  }

  void _onVoiceRoomClosed(VoiceRoomClosed event, Emitter<VoiceState> emit) {
     emit(VoiceDisconnected());
  }

  @override
  Future<void> close() {
    webRTCService.dispose();
    return super.close();
  }
}
