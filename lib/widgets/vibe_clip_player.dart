import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VibeClipPlayer extends StatefulWidget {
  final String videoUrl;

  const VibeClipPlayer({Key? key, required this.videoUrl}) : super(key: key);

  @override
  _VibeClipPlayerState createState() => _VibeClipPlayerState();
}

class _VibeClipPlayerState extends State<VibeClipPlayer> {
  late VideoPlayerController _controller;
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
      ..initialize().then((_) {
        setState(() {
          _initialized = true;
        });
        _controller.setLooping(true);
        _controller.play();
      });
  }

  @override
  Widget build(BuildContext context) {
    if (!_initialized) {
      return Center(child: CircularProgressIndicator(color: Colors.white));
    }
    return AspectRatio(
      aspectRatio: _controller.value.aspectRatio,
      child: VideoPlayer(_controller),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
