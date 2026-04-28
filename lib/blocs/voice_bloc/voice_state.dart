import 'package:equatable/equatable.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';

abstract class VoiceState extends Equatable {
  const VoiceState();

  @override
  List<Object?> get props => [];
}

class VoiceInitial extends VoiceState {}

class VoiceConnecting extends VoiceState {}

class VoiceConnected extends VoiceState {
  final MediaStream? remoteStream;

  const VoiceConnected({this.remoteStream});

  @override
  List<Object?> get props => [remoteStream];
}

class VoiceDisconnected extends VoiceState {}

class VoiceError extends VoiceState {
  final String message;

  const VoiceError(this.message);

  @override
  List<Object?> get props => [message];
}
