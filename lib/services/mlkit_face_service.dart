import 'dart:io';
import 'dart:math';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';

class MLKitFaceService {
  final FaceDetector _faceDetector;

  MLKitFaceService()
      : _faceDetector = FaceDetector(
          options: FaceDetectorOptions(
            enableLandmarks: true,
            enableClassification: true, // For blink/smile detection
            performanceMode: FaceDetectorMode.accurate,
          ),
        );

  Future<Face?> detectFace(File imageFile) async {
    final inputImage = InputImage.fromFile(imageFile);
    final faces = await _faceDetector.processImage(inputImage);
    if (faces.isEmpty) return null;
    return faces.first; // Return the most prominent face
  }

  Map<String, double>? extractGeometricHash(Face face) {
    final leftEye = face.landmarks[FaceLandmarkType.leftEye];
    final rightEye = face.landmarks[FaceLandmarkType.rightEye];
    final noseBase = face.landmarks[FaceLandmarkType.noseBase];
    final bottomMouth = face.landmarks[FaceLandmarkType.bottomMouth];
    final leftEar = face.landmarks[FaceLandmarkType.leftEar];
    final rightEar = face.landmarks[FaceLandmarkType.rightEar];

    if (leftEye == null || rightEye == null || noseBase == null || bottomMouth == null || leftEar == null || rightEar == null) {
      return null;
    }

    // Calculate relative distances to create a scale-invariant geometric hash
    double eyeDistance = _distance(leftEye.position, rightEye.position);
    double noseToMouth = _distance(noseBase.position, bottomMouth.position);
    double jawWidth = _distance(leftEar.position, rightEar.position);

    if (eyeDistance == 0) return null;

    return {
      'eye_ratio': eyeDistance / jawWidth,
      'nose_mouth_ratio': noseToMouth / eyeDistance,
      'jaw_ratio': jawWidth / eyeDistance,
    };
  }

  double _distance(Point<int> p1, Point<int> p2) {
    return sqrt(pow(p1.x - p2.x, 2) + pow(p1.y - p2.y, 2));
  }

  void dispose() {
    _faceDetector.close();
  }
}
