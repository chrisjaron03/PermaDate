import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:hive/hive.dart';
// import 'package:path_provider/path_provider.dart';

import 'blocs/camera_bloc/camera_bloc.dart';
import 'blocs/feed_bloc/feed_bloc.dart';
import 'blocs/match_bloc/match_bloc.dart';
import 'blocs/dare_bloc/dare_bloc.dart';
import 'blocs/voice_bloc/voice_bloc.dart';
import 'blocs/liveness_bloc/liveness_bloc.dart';

import 'services/cloudflare_api_service.dart';
import 'services/firebase_auth_service.dart';
import 'services/webrtc_service.dart';
import 'services/mlkit_face_service.dart';
import 'services/revenuecat_service.dart';

import 'screens/feed/feed_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase (Requires google-services.json/GoogleService-Info.plist)
  // await Firebase.initializeApp();

  // Initialize Hive
  // final appDocumentDir = await getApplicationDocumentsDirectory();
  // Hive.init(appDocumentDir.path);

  // Initialize Services
  final firebaseAuthService = FirebaseAuthService();
  final cloudflareApiService = CloudflareApiService(firebaseAuthService);
  final webrtcService = WebRTCService();
  final mlkitFaceService = MLKitFaceService();
  final revenueCatService = RevenueCatService();

  // Try anonymous sign in for dev
  // await firebaseAuthService.signInAnonymously();
  // await revenueCatService.init(firebaseAuthService.currentUser?.uid ?? 'anon');

  runApp(SparkApp(
    cloudflareApiService: cloudflareApiService,
    webrtcService: webrtcService,
    mlkitFaceService: mlkitFaceService,
  ));
}

class SparkApp extends StatelessWidget {
  final CloudflareApiService cloudflareApiService;
  final WebRTCService webrtcService;
  final MLKitFaceService mlkitFaceService;

  const SparkApp({
    Key? key,
    required this.cloudflareApiService,
    required this.webrtcService,
    required this.mlkitFaceService,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CameraBloc>(create: (_) => CameraBloc(cloudflareApiService)),
        BlocProvider<FeedBloc>(create: (_) => FeedBloc(cloudflareApiService)),
        BlocProvider<MatchBloc>(create: (_) => MatchBloc(cloudflareApiService)),
        BlocProvider<DareBloc>(create: (_) => DareBloc(cloudflareApiService)),
        BlocProvider<VoiceBloc>(create: (_) => VoiceBloc(webrtcService)),
        BlocProvider<LivenessBloc>(create: (_) => LivenessBloc(mlkitFaceService, cloudflareApiService)),
      ],
      child: MaterialApp(
        title: 'Spark',
        theme: ThemeData(
          primarySwatch: Colors.orange,
          scaffoldBackgroundColor: Colors.black,
          brightness: Brightness.dark,
        ),
        home: FeedScreen(),
      ),
    );
  }
}
