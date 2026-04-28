import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../blocs/feed_bloc/feed_bloc.dart';
import '../../blocs/feed_bloc/feed_event.dart';
import '../../blocs/feed_bloc/feed_state.dart';
import '../../widgets/vibe_clip_player.dart';

class FeedScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: BlocBuilder<FeedBloc, FeedState>(
        builder: (context, state) {
          if (state is FeedInitial) {
            context.read<FeedBloc>().add(LoadFeed());
            return Center(child: CircularProgressIndicator());
          } else if (state is FeedLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is FeedLoaded) {
            if (state.clips.isEmpty) {
              return Center(child: Text("No one nearby. Check back later.", style: TextStyle(color: Colors.white)));
            }
            return PageView.builder(
              scrollDirection: Axis.vertical,
              itemCount: state.clips.length,
              itemBuilder: (context, index) {
                final clip = state.clips[index];
                return Stack(
                  fit: StackFit.expand,
                  children: [
                    VibeClipPlayer(videoUrl: clip.videoUrl),
                    Positioned(
                      bottom: 40,
                      right: 20,
                      child: FloatingActionButton(
                        backgroundColor: Colors.orangeAccent,
                        child: Icon(Icons.bolt, color: Colors.white),
                        onPressed: () {
                          context.read<FeedBloc>().add(MatchInterest(clip.userId));
                        },
                      ),
                    ),
                  ],
                );
              },
            );
          } else if (state is FeedError) {
            return Center(child: Text(state.message, style: TextStyle(color: Colors.red)));
          }
          return Container();
        },
      ),
    );
  }
}
