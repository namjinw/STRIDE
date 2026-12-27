class User {
  final int id; // 1,
  final String nickname; // "러너"

  User({required this.id, required this.nickname});

  factory User.fromJson(Map<String, dynamic> json) =>
      User(id: json['id'], nickname: json['nickname']);
}
