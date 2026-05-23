class RingtoneModel {
  final String? ringtoneId;
  final String name;

  RingtoneModel({
    this.ringtoneId,
    required this.name,
  });

  factory RingtoneModel.fromJson(String id, Map<String, dynamic> json) =>
      RingtoneModel(ringtoneId: id, name: json['name']);
}
