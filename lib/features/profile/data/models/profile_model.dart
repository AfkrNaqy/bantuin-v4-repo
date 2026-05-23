class ProfileModel {
  final String? userId;
  final String username;
  final String email;
  final String job;
  final String phone;
  final String photo;
  final String? fcmToken;
  final int point;
  final int notesCount;

  ProfileModel({
    this.userId,
    required this.username,
    required this.email,
    required this.job,
    required this.phone,
    required this.photo,
    this.fcmToken,
    required this.point,
    required this.notesCount,
  });

  ProfileModel copyWith({
    String? userId,
    String? username,
    String? email,
    String? job,
    String? phone,
    String? photo,
    String? fcmToken,
    int? point,
    int? notesCount,
  }) {
    return ProfileModel(
      username: username ?? this.username,
      email: email ?? this.email,
      job: job ?? this.job,
      phone: phone ?? this.phone,
      photo: photo ?? this.photo,
      point: point ?? this.point,
      notesCount: notesCount ?? this.notesCount,
    );
  }

  factory ProfileModel.fromJson(String id, Map<String, dynamic> json) =>
      ProfileModel(
        userId: id,
        username: json['username'],
        email: json['email'],
        job: json['job'],
        phone: json['phone'],
        photo: json['photo'] ??
            'https://cdn.pixabay.com/photo/2020/06/21/05/59/lady-5323329_1280.png',
        fcmToken: json['fcm_token'],
        point: json['point'],
        notesCount: json['notes_count'],
      );

  Map<String, dynamic> toJson() => {
        "username": username,
        "photo": photo,
        "phone": phone,
        "point": point,
        "notes_count": notesCount,
        "job": job,
      };
}
