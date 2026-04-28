class Match {
  final String id;
  final String userA;
  final String userB;
  final bool voiceDone;
  final bool dmUnlocked;
  final DateTime expiresAt;
  final DateTime createdAt;

  Match({
    required this.id,
    required this.userA,
    required this.userB,
    required this.voiceDone,
    required this.dmUnlocked,
    required this.expiresAt,
    required this.createdAt,
  });

  factory Match.fromJson(Map<String, dynamic> json) {
    return Match(
      id: json['id'],
      userA: json['user_a'],
      userB: json['user_b'],
      voiceDone: json['voice_done'] == 1 || json['voice_done'] == true,
      dmUnlocked: json['dm_unlocked'] == 1 || json['dm_unlocked'] == true,
      expiresAt: DateTime.parse(json['expires_at']),
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_a': userA,
      'user_b': userB,
      'voice_done': voiceDone,
      'dm_unlocked': dmUnlocked,
      'expires_at': expiresAt.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
    };
  }
}
