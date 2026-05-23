import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../profile/data/models/user_field_model.dart';

class InvitationModel {
  final String? invitationId;
  final String action;
  final DateTime createdAt;
  final bool isSelect;
  final UserFieldModel member;
  final String message;
  final String? noteId;
  final String? note;
  final String? teamId;
  final String? teamName;
  final UserFieldModel sender;

  InvitationModel({
    this.invitationId,
    required this.action,
    required this.createdAt,
    required this.isSelect,
    required this.member,
    required this.message,
    this.noteId,
    this.note,
    this.teamId,
    this.teamName,
    required this.sender,
  });

  InvitationModel copyWith({
    String? invitationId,
    String? action,
    DateTime? createdAt,
    bool? isSelect,
    UserFieldModel? member,
    String? message,
    String? noteId,
    String? note,
    String? teamId,
    String? teamName,
    UserFieldModel? sender,
  }) {
    return InvitationModel(
      invitationId: invitationId ?? this.invitationId,
      action: action ?? this.action,
      createdAt: createdAt ?? this.createdAt,
      isSelect: isSelect ?? this.isSelect,
      member: member ?? this.member,
      message: message ?? this.message,
      sender: sender ?? this.sender,
      note: note ?? this.note,
      noteId: noteId ?? this.noteId,
      teamId: teamId ?? this.teamId,
      teamName: teamName ?? this.teamName,
    );
  }

  // final InvitationDetail invitationDetail;
  factory InvitationModel.fromJson(String id, Map<String, dynamic> json) =>
      InvitationModel(
        invitationId: id,
        action: json['action'] ?? 'null',
        createdAt: (json['created_at'] as Timestamp).toDate() ?? DateTime.now(),
        isSelect: json['is_select'] ?? false,
        member: UserFieldModel.fromJson(json['member'] ?? null),
        message: json['message'] ?? 'null',
        noteId: json['note_id'],
        note: json['note'] ?? 'null',
        teamId: json['team_id'] ?? 'null',
        teamName: json['team_name'] ?? 'null',
        // photo: json['photo'] ??
        //     'https://cdn.pixabay.com/photo/2020/06/21/05/59/lady-5323329_1280.png',
        sender: UserFieldModel.fromJson(json['sender'] ?? null),
      );

  Map<String, dynamic> toJson() => {
        "action": action,
        "created_at": createdAt,
        "is_select": isSelect,
        "member": member.toJson(),
        "message": message,
        "note_id": noteId,
        "note": note,
        "team_id": teamId,
        "team_name": teamName,
        "sender": sender.toJson(),
      };

  // InvitationModel({required this.invitationId, });
}

// class InvitationDetail {
//   final String action;
//   final DateTime createdAt;
//   final bool isSelect;
//   final UserFieldModel member;
//   final String message;
//   final String? noteId;
//   final String? note;
//   final String? teamId;
//   final String? teamName;
//   final UserFieldModel sender;

//   InvitationDetail({
//     required this.action,
//     required this.createdAt,
//     required this.isSelect,
//     required this.member,
//     required this.message,
//     this.noteId,
//     this.note,
//     this.teamId,
//     this.teamName,
//     required this.sender,
//   });

//   factory InvitationDetail.fromJson(Map<String, dynamic> json) =>
//       InvitationDetail(
//         action: json['action'] ?? 'null',
//         createdAt: (json['created_at'] as Timestamp).toDate() ?? DateTime.now(),
//         isSelect: json['is_select'] ?? false,
//         member: UserFieldModel.fromJson(json['member'] ?? null),
//         message: json['message'] ?? 'null',
//         noteId: json['note_id'],
//         note: json['note'] ?? 'null',
//         teamId: json['team_id'] ?? 'null',
//         teamName: json['team_name'] ?? 'null',
//         // photo: json['photo'] ??
//         //     'https://cdn.pixabay.com/photo/2020/06/21/05/59/lady-5323329_1280.png',
//         sender: UserFieldModel.fromJson(json['sender'] ?? null),
//       );

//   Map<String, dynamic> toJson() => {
//         "action": action,
//         "created_at": createdAt,
//         "is_select": isSelect,
//         "member": member.toJson(),
//         "message": message,
//         "note_id": noteId ?? null,
//         "note": note ?? null,
//         "team_id": teamId ?? null,
//         "team_name": teamName ?? null,
//         "sender": sender.toJson(),
//       };
// }
