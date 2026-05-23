import '../models/invitation_model.dart';
import '../../../profile/data/models/user_field_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class InvitationFirebase {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<InvitationModel>> fetchInvitation() async {
    final response = await _firestore.collection('invitation').get();
    final result = response.docs
        .map((e) => InvitationModel.fromJson(e.id, e.data()))
        .toList();
    return result;
  }

  Future<InvitationModel> getInvitationById(String invId) async {
    final response = await _firestore.collection('invitation').doc(invId).get();
    final result = InvitationModel.fromJson(response.id, response.data()!);
    return result;
  }

  Future confirmInvitation(String action, String invId) async {
    await _firestore.collection('invitation').doc(invId).update({
      'action': action,
      'is_select': true,
    });
  }

  Future deleteInvitation(String id) async {
    try {
      final listInvitation = await fetchInvitation();
      for (var element in listInvitation) {
        if (element.noteId == id) {
          await _firestore
              .collection('invitation')
              .doc(element.invitationId)
              .delete();
        }
        if (element.teamId == id) {
          await _firestore
              .collection('invitation')
              .doc(element.invitationId)
              .delete();
        }
      }
    } catch (e) {
      rethrow;
    }
  }

  Future updateTokenInv(String userId, String newToken) async {
    final response = await fetchInvitation();
    final data = response
        .where(
          (element) =>
              element.member.userId == userId && element.isSelect == false,
        )
        .toList();
    data.forEach((element) async {
      var invId = element.invitationId;
      final newMemberData = UserFieldModel(
        userId: element.member.userId,
        username: element.member.username,
        email: element.member.email,
        job: element.member.job,
        photo: element.member.photo,
        fcmToken: newToken,
      );
      await _firestore.collection('invitation').doc(invId).update({
        'member': newMemberData.toJson(),
      });
    });
  }

  // KIRIM UNDANGAN KE MEMBER
  Future sendInvitationMember(InvitationModel invModel) async {
    final invRef = await _firestore.collection('invitation').doc();
    try {
      await invRef.set(invModel.toJson());
    } catch (e) {
      rethrow;
    }
  }
}
