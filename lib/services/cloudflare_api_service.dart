import 'package:dio/dio.dart';
import 'firebase_auth_service.dart';

class CloudflareApiService {
  final Dio _dio = Dio(BaseOptions(baseUrl: 'https://api.spark.example.com')); // Replace with real URL
  final FirebaseAuthService _authService;

  CloudflareApiService(this._authService) {
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await _authService.getIdToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
    ));
  }

  Future<Map<String, dynamic>> verifyAuth() async {
    final response = await _dio.post('/auth/verify');
    return response.data;
  }

  Future<String> getSignedUploadUrl(String contentType) async {
    final response = await _dio.post('/media/signed-upload', data: {
      'content_type': contentType,
    });
    return response.data['upload_url'];
  }

  Future<void> submitLiveness(Map<String, dynamic> livenessData) async {
    await _dio.post('/liveness/submit', data: livenessData);
  }

  Future<List<dynamic>> getFeed() async {
    final response = await _dio.get('/feed');
    return response.data['clips'] ?? [];
  }

  Future<void> matchInterest(String toUserId) async {
    await _dio.post('/match/interest', data: {'to_user': toUserId});
  }

  Future<void> sendDare(String toUserId, String dareType) async {
    await _dio.post('/dare/send', data: {
      'to_user': toUserId,
      'dare_type': dareType,
    });
  }

  Future<void> respondDare(String dareId, String r2Key) async {
    await _dio.post('/dare/respond', data: {
      'dare_id': dareId,
      'clip_r2_key': r2Key,
    });
  }

  Future<void> reportUser(String reportedId, String reason) async {
    await _dio.post('/report', data: {
      'reported_id': reportedId,
      'reason': reason,
    });
  }

  Future<List<dynamic>> getSparkSpots(String city) async {
    final response = await _dio.get('/spark-spots/$city');
    return response.data['spots'] ?? [];
  }
}
