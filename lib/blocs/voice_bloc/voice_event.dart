import 'package:equatable/equatable.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

abstract class VoiceEvent extends Equatable {
  const VoiceEvent();

  @override
  List<Object?> get props => [];
}

class JoinVoiceRoom extends VoiceEvent {
  final String roomId;
  final String wsUrl;
  final String token;

  const JoinVoiceRoom(this.roomId, this.wsUrl, this.token);

  @override
  List<Object?> get props => [roomId, wsUrl, token];
}

class RemoteStreamReceived extends VoiceEvent {
  final MediaStream stream;

  const RemoteStreamReceived(this.stream);

  @override
  List<Object?> get props => [stream];
}

class LeaveVoiceRoom extends VoiceEvent {}

class VoiceRoomClosed extends VoiceEvent {}
