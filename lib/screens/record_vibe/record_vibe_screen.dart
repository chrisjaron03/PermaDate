import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:camera/camera.dart';
import '../../blocs/camera_bloc/camera_bloc.dart';
import '../../blocs/camera_bloc/camera_event.dart';
import '../../blocs/camera_bloc/camera_state.dart';

class RecordVibeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: BlocConsumer<CameraBloc, CameraState>(
        listener: (context, state) {
          if (state is CameraSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Vibe posted!')));
            Navigator.pop(context); // Go back to feed or profile
          } else if (state is CameraError) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          if (state is CameraInitial) {
            context.read<CameraBloc>().add(InitializeCamera());
            return Center(child: CircularProgressIndicator());
          } else if (state is CameraReady) {
            return Stack(
              fit: StackFit.expand,
              children: [
                CameraPreview(state.controller),
                Positioned(
                  bottom: 40,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: GestureDetector(
                      onTap: () => context.read<CameraBloc>().add(StartRecording()),
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 4),
                          color: Colors.transparent,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          } else if (state is CameraRecording) {
            return Stack(
              fit: StackFit.expand,
              children: [
                CameraPreview(state.controller),
                Positioned(
                  bottom: 40,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: GestureDetector(
                      onTap: () => context.read<CameraBloc>().add(StopRecording()),
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          } else if (state is CameraUploading) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: Colors.orangeAccent),
                  SizedBox(height: 16),
                  Text("Uploading Vibe...", style: TextStyle(color: Colors.white)),
                ],
              ),
            );
          }
          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
