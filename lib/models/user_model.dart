class UserModel {
  final String uid;
  final String name;
  final String email;
  final int points;
  final String level;
  final String? photoUrl;

  const UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.points,
    required this.level,
    this.photoUrl,
  });

  UserModel copyWith({
    String? uid,
    String? name,
    String? email,
    int? points,
    String? level,
    String? photoUrl,
  }) {
    return UserModel(
      uid: uid ?? this.uid,
      name: name ?? this.name,
      email: email ?? this.email,
      points: points ?? this.points,
      level: level ?? this.level,
      photoUrl: photoUrl ?? this.photoUrl,
    );
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      points: map['points'] ?? 0,
      level: map['level'] ?? 'Bronze',
      photoUrl: map['photoUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'points': points,
      'level': level,
      'photoUrl': photoUrl,
    };
  }
}