class Clip {
  final String id;
  final String userId;
  final String r2Key;
  final String videoUrl;
  final DateTime expiresAt;
  final DateTime createdAt;

  Clip({
    required this.id,
    required this.userId,
    required this.r2Key,
    required this.videoUrl,
    required this.expiresAt,
    required this.createdAt,
  });

  factory Clip.fromJson(Map<String, dynamic> json) {
    return Clip(
      id: json['id'],
      userId: json['user_id'],
      r2Key: json['r2_key'],
      videoUrl: json['video_url'] ?? '', // Populated by worker
      expiresAt: DateTime.parse(json['expires_at']),
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'r2_key': r2Key,
      'video_url': videoUrl,
      'expires_at': expiresAt.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
    };
  }
}
