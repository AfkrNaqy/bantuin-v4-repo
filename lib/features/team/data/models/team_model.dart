import '../../../profile/data/models/user_field_model.dart';

class TeamModel {
  final String? teamId;
  final String name;
  final String img;
  final String ownerId;
  final UserFieldModel ownerData;
  final List<UserFieldModel> member;

  TeamModel({
    this.teamId,
    required this.name,
    required this.img,
    required this.ownerId,
    required this.ownerData,
    required this.member,
  });

  TeamModel copyWith({
    String? teamId,
    String? name,
    String? img,
    String? ownerId,
    UserFieldModel? ownerData,
    List<UserFieldModel>? member,
  }) {
    return TeamModel(
      name: name ?? this.name,
      img: img ?? this.img,
      ownerId: ownerId ?? this.ownerId,
      ownerData: ownerData ?? this.ownerData,
      member: member ?? this.member,
    );
  }

  factory TeamModel.fromJson(String id, Map<String, dynamic> json) => TeamModel(
        teamId: id,
        name: json['name'],
        img: json['img'],
        ownerId: json['owner_id'] ?? '',
        ownerData: UserFieldModel.fromJson(json['owner']),
        member: json['member'] == null
            ? []
            : (json['member'] as List)
                .map((e) => UserFieldModel.fromJson(e))
                .toList(),
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'img': img,
        'owner_id': ownerId,
        'owner': ownerData.toJson(),
        'member': member.map((e) => e.toJson()),
      };
}


