import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../profile/data/models/user_field_model.dart';


class NoteModel {
  final String? noteId;
  final String subject;
  final String description;
  final DateTime eventDate;
  final List<FileNoteModel>? files;
  final DateTime reminder;
  final List<UserFieldModel> member;
  final String ringtoneId;
  final String ringtone;
  final String noteType;
  final String status;
  final UserFieldModel? owner;
  final String userId;
  final String? columnId;
  final String? teamId;

  NoteModel({
    this.noteId,
    required this.subject,
    required this.description,
    required this.eventDate,
    this.files,
    required this.reminder,
    required this.member,
    required this.ringtoneId,
    required this.ringtone,
    required this.noteType,
    required this.status,
    this.owner,
    required this.userId,
    this.columnId,
    this.teamId,
  });

  NoteModel copyWith({
    String? noteId,
    String? subject,
    String? description,
    DateTime? eventDate,
    List<FileNoteModel>? files,
    DateTime? reminder,
    List<UserFieldModel>? member,
    String? ringtoneId,
    String? ringtone,
    String? noteType,
    String? status,
    UserFieldModel? owner,
    String? userId,
    String? columnId,
    String? teamId,
  }) {
    return NoteModel(
      noteId: noteId ?? this.noteId,
      subject: subject ?? this.subject,
      description: description ?? this.description,
      eventDate: eventDate ?? this.eventDate,
      files: files ?? this.files,
      reminder: reminder ?? this.reminder,
      member: member ?? this.member,
      ringtoneId: ringtoneId ?? this.ringtone,
      ringtone: ringtone ?? this.ringtone,
      noteType: noteType ?? this.noteType,
      status: status ?? this.status,
      owner: owner ?? this.owner,
      userId: userId ?? this.userId,
      columnId: columnId ?? this.columnId,
      teamId: teamId ?? this.teamId,
    );
  }

  factory NoteModel.fromJson(String id, Map<String, dynamic> json) => NoteModel(
        noteId: id,
        subject: json["subject"] ?? 'null',
        description: json["description"] ?? 'null',
        eventDate: (json['event_date'] as Timestamp).toDate() ?? DateTime.now(),
        files: json['files'] == null
            ? []
            : (json['files'] as List)
                .map((e) => FileNoteModel.fromJson(e))
                .toList(),
        reminder: (json['reminder'] as Timestamp).toDate() ?? DateTime.now(),
        member: json['member'] == null
            ? []
            : (json['member'] as List)
                .map((e) => UserFieldModel.fromJson(e))
                .toList(),
        ringtoneId: json["ringtone_id"] ?? 'null',
        ringtone: json["ringtone"] ?? 'null',
        noteType: json["note_type"] ?? 'null',
        status: json["status"] ?? 'null',
        owner: UserFieldModel.fromJson(json["owner"] ?? null),
        userId: json["user_id"] ?? 'null',
        columnId: json["column_id"] ?? 'null',
        teamId: json["team_id"] ?? 'null',
      );

  Map<String, dynamic> toJson() => {
        'subject': subject,
        'description': description,
        'event_date': eventDate,
        'reminder': reminder,
        'member': member.map((e) => e.toJson()),
        'ringtone_id': ringtoneId,
        'ringtone': ringtone,
        'note_type': noteType,
        'status': status,
        'owner': owner!.toJson(),
        'user_id': userId,
        'column_id' : columnId,
        'team_id' : teamId,
      };
}

class FileNoteModel {
  final String userId;
  final String fileUrl;
  final String fileName;

  FileNoteModel(
      {required this.userId, required this.fileUrl, required this.fileName});

  factory FileNoteModel.fromJson(Map<String, dynamic> json) => FileNoteModel(
        userId: json['user_id'],
        fileUrl: json['file_url'],
        fileName: json['file_name'],
      );

  Map<String, dynamic> toJson() => {
        'user_id': userId,
        'file_url': fileUrl,
        'file_name': fileName,
      };
}
