class Dare {
  final String id;
  final String fromUser;
  final String toUser;
  final String dareType;
  final String? clipR2Key;
  final DateTime? respondedAt;

  Dare({
    required this.id,
    required this.fromUser,
    required this.toUser,
    required this.dareType,
    this.clipR2Key,
    this.respondedAt,
  });

  factory Dare.fromJson(Map<String, dynamic> json) {
    return Dare(
      id: json['id'],
      fromUser: json['from_user'],
      toUser: json['to_user'],
      dareType: json['dare_type'],
      clipR2Key: json['clip_r2_key'],
      respondedAt: json['responded_at'] != null ? DateTime.parse(json['responded_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'from_user': fromUser,
      'to_user': toUser,
      'dare_type': dareType,
      'clip_r2_key': clipR2Key,
      'responded_at': respondedAt?.toIso8601String(),
    };
  }
}
