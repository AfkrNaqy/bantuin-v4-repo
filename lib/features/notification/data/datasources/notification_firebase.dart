import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/notification_model.dart';

class NotificationFirebase {
  final _firestore = FirebaseFirestore.instance;

  Future<List<NotificationModel>> getNotification(String userId) async {
    final response = await _firestore.collection('notification').get();
    final result = response.docs
        .where(
          (element) => userId == element.data()['user_id'],
        )
        .map((e) => NotificationModel.fromJson(e.id, e.data()))
        .toList();
    return result;
  }

  Future updateFcmToken(String token, String userId) async {
    try {
      final notifData = await getNotification(userId);
      notifData.forEach(
        (element) async {
          try {
            await _firestore
                .collection('notification')
                .doc(element.notifId)
                .update({"fcm_token": token});
          } catch (e) {
            rethrow;
          }
        },
      );
    } on FirebaseException catch (e) {
      return e;
    }
  }

  Future postNotification(NotificationModel request) async {
    try {
      await _firestore.collection('notification').add(request.toJson());
    } on FirebaseException catch (e) {
      return e;
    }
  }

  Future updateNotification(
      String userId, String noteId, NotificationModel request) async {
    try {
      final response = await _firestore.collection('notification').get();
      final listOfNotif = response.docs
          .map(
            (e) => NotificationModel.fromJson(e.id, e.data()),
          )
          .toList();
      // final listOfNotif = await getNotification(userId);
      for (var i = 0; i < listOfNotif.length; i++) {
        final notifData = listOfNotif[i];
        if (notifData.noteId == noteId) {
          await _firestore
              .collection('notification')
              .doc(notifData.notifId)
              .update(request.toJson());
        }
      }
    } catch (e) {}
  }

  Future deleteNotification(String noteId) async {
    try {
      final response = await _firestore.collection('notification').get();
      final listNotification = response.docs
          .map((e) => NotificationModel.fromJson(e.id, e.data()))
          .toList();
      for (var element in listNotification) {
        if (element.noteId == noteId) {
          _firestore.collection('notification').doc(element.notifId).delete();
        }
      }
    } catch (e) {
      rethrow;
    }
  }
}
