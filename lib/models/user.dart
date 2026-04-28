class User {
  final String id;
  final String firebaseUid;
  final String geohash;
  final String faceHash;
  final double honestyScore;
  final DateTime verifiedAt;
  final DateTime createdAt;
  final int responseRate;
  final int avgConvLength;
  final int dareRate;
  final int reportCount;
  final String ringColor;

  User({
    required this.id,
    required this.firebaseUid,
    required this.geohash,
    required this.faceHash,
    required this.honestyScore,
    required this.verifiedAt,
    required this.createdAt,
    required this.responseRate,
    required this.avgConvLength,
    required this.dareRate,
    required this.reportCount,
    required this.ringColor,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      firebaseUid: json['firebase_uid'],
      geohash: json['geohash'],
      faceHash: json['face_hash'],
      honestyScore: (json['honesty_score'] as num?)?.toDouble() ?? 0.0,
      verifiedAt: DateTime.parse(json['verified_at']),
      createdAt: DateTime.parse(json['created_at']),
      responseRate: json['response_rate'] ?? 0,
      avgConvLength: json['avg_conv_length'] ?? 0,
      dareRate: json['dare_rate'] ?? 0,
      reportCount: json['report_count'] ?? 0,
      ringColor: json['ring_color'] ?? 'green',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firebase_uid': firebaseUid,
      'geohash': geohash,
      'face_hash': faceHash,
      'honesty_score': honestyScore,
      'verified_at': verifiedAt.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'response_rate': responseRate,
      'avg_conv_length': avgConvLength,
      'dare_rate': dareRate,
      'report_count': reportCount,
      'ring_color': ringColor,
    };
  }
}
