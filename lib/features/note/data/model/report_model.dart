import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../profile/data/models/user_field_model.dart';

class ReportModel {
  final String? reportId;
  final String action;
  final DateTime createdAt;
  final String? fileName;
  final String? fileUrl;
  final String noteId;
  final UserFieldModel userData;

  ReportModel({
    this.reportId,
    required this.action,
    required this.createdAt,
    this.fileName,
    this.fileUrl,
    required this.noteId,
    required this.userData,
  });

  ReportModel copyWith({
    String? reportId,
    String? action,
    DateTime? createdAt,
    String? fileName,
    String? fileUrl,
    String? noteId,
    UserFieldModel? userData,
  }) {
    return ReportModel(
      action: action ?? this.action,
      createdAt: createdAt ?? this.createdAt,
      fileName: fileName ?? this.fileName,
      fileUrl: fileUrl ?? this.fileUrl,
      noteId: noteId ?? this.noteId,
      userData: userData ?? this.userData,
    );
  }

  factory ReportModel.fromJson(String id, Map<String, dynamic> json) =>
      ReportModel(
        reportId: id,
        action: json['action'],
        createdAt: (json['created_at'] as Timestamp).toDate(),
        fileName: json['file_name'] ?? '',
        fileUrl: json['file_url'] ?? '',
        noteId: json['note_id'],
        userData: UserFieldModel.fromJson(json['user_data']),
      );

  Map<String, dynamic> toJson() => {
        'action': action,
        'created_at': createdAt,
        'file_name': fileName,
        'file_url': fileUrl,
        'note_id': noteId,
        'user_data': userData.toJson(),
      };
}
