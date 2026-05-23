class FireRegister {
  final String username;
  final String phone;
  final String job;
  final String email;
  String? fcmToken;
  String? photoUrl;
  int? point;
  int? noteCount;

  FireRegister({
    required this.username,
    required this.phone,
    required this.job,
    required this.email,
    this.fcmToken,
    this.photoUrl,
    this.point,
    this.noteCount,
  });

  Map<String, dynamic> toJson() => {
        'username': username,
        'phone': phone,
        'job': job,
        'email': email,
        'fcm_token': fcmToken,
        'photo':
            'https://cdn.pixabay.com/photo/2020/06/21/05/59/lady-5323329_1280.png',
        'point': point,
        'notes_count': noteCount,
      };
}
