import 'dart:convert';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

class WebRTCService {
  RTCPeerConnection? _peerConnection;
  MediaStream? _localStream;
  WebSocketChannel? _signalingChannel;
  final Function(MediaStream stream)? onRemoteStream;
  final Function()? onConnectionClosed;

  WebRTCService({this.onRemoteStream, this.onConnectionClosed});

  Future<void> joinRoom(String roomId, String wsUrl, String token) async {
    _signalingChannel = WebSocketChannel.connect(Uri.parse('$wsUrl?token=$token'));

    _signalingChannel!.stream.listen((message) {
      _handleSignalingMessage(jsonDecode(message));
    });

    await _initializeWebRTC();
  }

  Future<void> _initializeWebRTC() async {
    final configuration = {
      'iceServers': [
        {'urls': 'stun:stun.l.google.com:19302'},
      ]
    };

    _peerConnection = await createPeerConnection(configuration);

    _peerConnection!.onIceCandidate = (candidate) {
      _sendSignalingMessage({
        'type': 'candidate',
        'candidate': {
          'sdpMLineIndex': candidate.sdpMLineIndex,
          'sdpMid': candidate.sdpMid,
          'candidate': candidate.candidate,
        }
      });
    };

    _peerConnection!.onTrack = (event) {
      if (event.streams.isNotEmpty && onRemoteStream != null) {
        onRemoteStream!(event.streams[0]);
      }
    };

    _peerConnection!.onConnectionState = (state) {
      if(state == RTCPeerConnectionState.RTCPeerConnectionStateClosed ||
         state == RTCPeerConnectionState.RTCPeerConnectionStateFailed ||
         state == RTCPeerConnectionState.RTCPeerConnectionStateDisconnected) {
           if(onConnectionClosed != null) {
             onConnectionClosed!();
           }
         }
    };

    // Get local audio stream
    _localStream = await navigator.mediaDevices.getUserMedia({'audio': true, 'video': false});
    _localStream!.getTracks().forEach((track) {
      _peerConnection!.addTrack(track, _localStream!);
    });
  }

  Future<void> createOffer() async {
    if (_peerConnection == null) return;
    final offer = await _peerConnection!.createOffer();
    await _peerConnection!.setLocalDescription(offer);
    _sendSignalingMessage({
      'type': 'offer',
      'sdp': offer.sdp,
    });
  }

  void _handleSignalingMessage(Map<String, dynamic> message) async {
    if (_peerConnection == null) return;

    if (message['type'] == 'offer') {
      await _peerConnection!.setRemoteDescription(RTCSessionDescription(message['sdp'], 'offer'));
      final answer = await _peerConnection!.createAnswer();
      await _peerConnection!.setLocalDescription(answer);
      _sendSignalingMessage({
        'type': 'answer',
        'sdp': answer.sdp,
      });
    } else if (message['type'] == 'answer') {
      await _peerConnection!.setRemoteDescription(RTCSessionDescription(message['sdp'], 'answer'));
    } else if (message['type'] == 'candidate') {
      final candidateData = message['candidate'];
      await _peerConnection!.addCandidate(RTCIceCandidate(
        candidateData['candidate'],
        candidateData['sdpMid'],
        candidateData['sdpMLineIndex'],
      ));
    }
  }

  void _sendSignalingMessage(Map<String, dynamic> message) {
    _signalingChannel?.sink.add(jsonEncode(message));
  }

  Future<void> dispose() async {
    await _localStream?.dispose();
    await _peerConnection?.close();
    await _signalingChannel?.sink.close();
  }
}
