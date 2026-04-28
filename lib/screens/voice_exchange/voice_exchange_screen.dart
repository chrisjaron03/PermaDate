import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_webrtc/flutter_webrtc.dart';
import '../../blocs/voice_bloc/voice_bloc.dart';
import '../../blocs/voice_bloc/voice_event.dart';
import '../../blocs/voice_bloc/voice_state.dart';

class VoiceExchangeScreen extends StatefulWidget {
  final String roomId;
  final String wsUrl;
  final String token;

  const VoiceExchangeScreen({Key? key, required this.roomId, required this.wsUrl, required this.token}) : super(key: key);

  @override
  _VoiceExchangeScreenState createState() => _VoiceExchangeScreenState();
}

class _VoiceExchangeScreenState extends State<VoiceExchangeScreen> {
  final RTCVideoRenderer _remoteRenderer = RTCVideoRenderer();

  @override
  void initState() {
    super.initState();
    _remoteRenderer.initialize();
    context.read<VoiceBloc>().add(JoinVoiceRoom(widget.roomId, widget.wsUrl, widget.token));
  }

  @override
  void dispose() {
    _remoteRenderer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text("Voice Handshake"), backgroundColor: Colors.black),
      body: BlocConsumer<VoiceBloc, VoiceState>(
        listener: (context, state) {
          if (state is VoiceConnected && state.remoteStream != null) {
            _remoteRenderer.srcObject = state.remoteStream;
          } else if (state is VoiceDisconnected) {
            Navigator.pop(context);
          }
        },
        builder: (context, state) {
          if (state is VoiceConnecting) {
             return Center(child: Text("Connecting...", style: TextStyle(color: Colors.white)));
          } else if (state is VoiceConnected) {
             return Center(
               child: Column(
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                   Icon(Icons.mic, color: Colors.orangeAccent, size: 64),
                   SizedBox(height: 20),
                   Text("Talk for 60s to unlock DMs", style: TextStyle(color: Colors.white70)),
                   // Hidden renderer for audio
                   SizedBox(width: 0, height: 0, child: RTCVideoView(_remoteRenderer)),
                   SizedBox(height: 40),
                   ElevatedButton(
                     style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                     onPressed: () => context.read<VoiceBloc>().add(LeaveVoiceRoom()),
                     child: Text("Hang Up"),
                   )
                 ],
               ),
             );
          } else if (state is VoiceError) {
             return Center(child: Text(state.message, style: TextStyle(color: Colors.red)));
          }
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
