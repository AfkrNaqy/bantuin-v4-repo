import 'package:bantuin_app_v4/features/invitation/data/datasources/invitation_firebase.dart';
import 'package:bantuin_app_v4/features/note/data/datasources/task_firebase.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../notification/data/datasources/notification_firebase.dart';
import '../../../notification/data/models/notification_model.dart';
import '../../../profile/data/models/user_field_model.dart';
import '../model/note_model.dart';
import '../model/report_model.dart';
import 'report_firebase.dart';

class NoteFirebase {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final ReportFirebase _reportFirebase = ReportFirebase();
  final NotificationFirebase _notifFirebase = NotificationFirebase();
  final TaskFirebase _taskFirebase = TaskFirebase();
  final InvitationFirebase _invitationFirebase = InvitationFirebase();

  Future<DocumentReference> getNoteId() async {
    DocumentReference noteRef = FirebaseFirestore.instance
        .collection('notes')
        .doc();
    return noteRef;
  }

  Future<List<NoteModel>> fetchNote() async {
    // var IdData = _firestore.collection('notes').id;
    var data = await _firestore
        .collection('notes')
        .get()
        .then(
          (value) => value.docs.map((e) {
            return NoteModel.fromJson(e.id, e.data());
          }).toList(),
        );
    return data;
  }

  Future<NoteModel> getNoteById(String noteId) async {
    try {
      var response = await _firestore.collection('notes').doc(noteId).get();
      final result = NoteModel.fromJson(response.id, response.data()!);
      return result;
    } catch (e) {
      rethrow;
    }
  }

  Future postNote(
    DocumentReference noteRef,
    NoteModel noteRequest,
    String fcmToken,
  ) async {
    final report = ReportModel(
      action: 'membuat catatan',
      createdAt: DateTime.now(),
      noteId: noteRef.id,
      userData: noteRequest.owner!,
    );
    final notifData = NotificationModel(
      noteId: noteRef.id,
      subject: noteRequest.subject,
      description: noteRequest.description,
      eventDate: noteRequest.eventDate,
      reminder: noteRequest.reminder,
      userId: noteRequest.owner!.userId,
      user: noteRequest.owner!.username,
      notifSent: false,
      fcmToken: fcmToken,
    );
    try {
      await _notifFirebase.postNotification(notifData);
      await noteRef.set(noteRequest.toJson());
      await _reportFirebase.postReport(report);
    } catch (e) {
      rethrow;
    }
  }

  Future editNote(NoteModel requestNote, String noteId, String fcmToken) async {
    final notifData = NotificationModel(
      noteId: noteId,
      subject: requestNote.subject,
      description: requestNote.description,
      eventDate: requestNote.eventDate,
      reminder: requestNote.reminder,
      userId: requestNote.owner!.userId,
      user: requestNote.owner!.username,
      notifSent: false,
      fcmToken: fcmToken,
    );
    try {
      await _firestore
          .collection('notes')
          .doc(noteId)
          .update(requestNote.toJson());
      _notifFirebase.updateNotification(
        requestNote.owner!.userId,
        noteId,
        notifData,
      );
    } catch (e) {
      rethrow;
    }
  }

  Future deleteNote(String noteId) async {
    try {
      await _firestore.collection('notes').doc(noteId).delete();
      await _reportFirebase.deleteReport(noteId);
      await _notifFirebase.deleteNotification(noteId);
      await _taskFirebase.deleteTask(noteId);
      await _invitationFirebase.deleteInvitation(noteId);
      Future.delayed(Duration(seconds: 2));
    } catch (e) {
      rethrow;
    }
  }

  Future completedNote(String noteId, String status) async {
    try {
      await _firestore.collection('notes').doc(noteId).update({
        'status': status,
      });
    } catch (e) {
      rethrow;
    }
  }

  Future deleteMember(String noteId, String memberId) async {
    final response = _firestore.collection('notes').doc(noteId);
    final noteRef = _firestore.collection('notes').doc(noteId);
    final result = await response.get().then(
      (value) => NoteModel.fromJson(value.id, value.data()!),
    );
    List<UserFieldModel> listOfMember = result.member;
    listOfMember.removeWhere((element) => element.userId == memberId);
    try {
      await noteRef.update({'member': listOfMember.map((e) => e.toJson())});
    } on FirebaseException catch (e) {
      return e;
    }
  }

  // TAMBAH DATA MEMBER KE NOTE, KETIKA SUDAH KONFIRMASI INVITATION
  Future addDataMember(String noteId, UserFieldModel member) async {
    final noteRef = await _firestore.collection('notes').doc(noteId);
    final response = await _firestore
        .collection('notes')
        .doc(noteId)
        .get()
        .then((value) => NoteModel.fromJson(value.id, value.data()!));
    List<UserFieldModel> users = response.member;
    if (response.member.isEmpty) {
      users.add(member);
      await noteRef.update({
        'member': users.map((e) => e.toJson()),
        'note_type': 'collaboration',
      });
    } else {
      users.add(member);
      await noteRef.update({'member': users.map((e) => e.toJson())});
    }
  }

  // Edit status ketika member selesai upload file
  Future updateNoteStatus(String status, String noteId) async {
    try {
      await _firestore.collection("notes").doc(noteId).update({
        "status": status,
      });
    } catch (e) {
      rethrow;
    }
  }

  // ----->>> UPLOAD FILE <<<------
  // ----->>> RINGTONE <<<------
}
