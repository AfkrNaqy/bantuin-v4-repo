import 'package:cloud_firestore/cloud_firestore.dart';

class NotificationModel {
  final String? notifId;
  final String noteId;
  final String subject;
  final String description;
  final DateTime eventDate;
  final DateTime reminder;
  final String userId;
  final String user;
  final bool notifSent;
  // final String? category;
  final String? fcmToken;

  NotificationModel({
    this.notifId,
    required this.noteId,
    required this.subject,
    required this.description,
    required this.eventDate,
    required this.reminder,
    required this.userId,
    required this.user,
    required this.notifSent,
    // this.category,
    this.fcmToken,
  });

  factory NotificationModel.fromJson(String id, Map<String, dynamic> json) => 
      NotificationModel(
        notifId: id,
        noteId: json['note_id'],
        subject: json['subject'],
        description: json['description'],
        eventDate: (json['event_date'] as Timestamp).toDate(),
        reminder: (json['reminder'] as Timestamp).toDate(),
        userId: json['user_id'],
        notifSent: json['notif_sent'] ?? false,
        // category: json['category'],
        user: json['user'],
      );

  Map<String, dynamic> toJson() => {
        'note_id': noteId,
        'subject': subject,
        'description': description,
        'event_date': eventDate,
        'reminder': reminder,
        'user_id': userId,
        'user': user,
        // 'category': category,
        'fcm_token': fcmToken,
        'notif_sent': notifSent
      };
}
