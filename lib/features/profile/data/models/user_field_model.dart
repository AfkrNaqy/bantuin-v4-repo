class UserFieldModel {
  final String userId;
  final String username;
  final String email;
  final String job;
  final String photo;
  final String fcmToken;

  UserFieldModel({
    required this.userId,
    required this.username,
    required this.email,
    required this.job,
    required this.photo,
    required this.fcmToken,
  });
  factory UserFieldModel.fromJson(Map<String, dynamic> json) => UserFieldModel(
        userId: json['user_id'] ?? 'null',
        username: json['username'] ?? 'null',
        email: json['email'] ?? 'null',
        job: json['job'] ?? 'null',
        photo: json['photo'] ?? 'null',
        fcmToken: json['fcm_token'] ?? 'null',
      );

  Map<String, dynamic> toJson() => {
        'user_id': userId,
        'username': username,
        'email': email,
        'job': job,
        'photo': photo,
        'fcm_token': fcmToken,
      };
}
