import 'dart:io';

import 'package:bantuin_app_v4/features/team/data/models/team_model.dart';
// import 'package:bantuin_app_v4/features/team/presentasion/team_detail/team_image_preview.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../../../invitation/data/models/invitation_model.dart';
import '../../../note/data/model/note_model.dart';
import '../../../note/data/model/report_model.dart';
import '../models/profile_model.dart';
import '../models/user_field_model.dart';

class ProfileFirebase {
  FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;
  //GET DATA USER LOGGED IN
  Future<ProfileModel> getUser() async {
    final _userUid = _auth.currentUser!.uid;
    final response = await _firestore
        .collection('user')
        .doc(_userUid)
        .get()
        .then((value) => ProfileModel.fromJson(value.id, value.data()!));
    return response;
  }

  //EDIT PROFILE
  Future editProfile(ProfileModel profile) async {
    await _auth.currentUser!.updateDisplayName(profile.username);
    try {
      await _firestore
          .collection('user')
          .doc(_auth.currentUser!.uid)
          .update(profile.toJson());
      final userData = await getUser();
      await updateUserFieldNote(userData);
      await updateUserFieldInvitation(userData);
      await updateUserFieldReport(userData);
      await updateUserFieldTeam(userData);
    } catch (e) {
      rethrow;
    }
  }

  //GET USER BY ID
  Future<ProfileModel> getUserById(String id) async {
    final response = await _firestore
        .collection('user')
        .doc(id)
        .get()
        .then((value) => ProfileModel.fromJson(value.id, value.data()!));
    return response;
  }

  // Get data user by email
  Future<ProfileModel> getUserByEmail(String emailMember) async {
    final response = await _firestore.collection('user').get();
    final result = response.docs
        .map((e) => ProfileModel.fromJson(e.id, e.data()))
        .toList();
    ProfileModel? data;
    for (var i = 0; i < result.length; i++) {
      data = result[i];
      if (data.email == emailMember) {
        break;
      }
    }
    return data!;
  }

  //NOTE REDUCTION
  Future noteReduction(String uid, int noteCount) async {
    await _firestore.collection('user').doc(uid).update({
      'notes_count': noteCount,
    });
  }

  // Tambah point untuk catatan personal
  Future addPointUser(String uid, int point) async {
    await _firestore.collection('user').doc(uid).update({'point': point});
  }

  // Tambah poin member ketika note colab completed
  Future addPointMember(List<UserFieldModel> member) async {
    for (var i = 0; i < member.length; i++) {
      final memberId = member[i].userId;
      final memberRef = _firestore.collection('user').doc(memberId);
      //data member
      final data = await memberRef.get().then(
        (value) => ProfileModel.fromJson(value.id, value.data()!),
      );
      //add point
      final newPoint = data.point + 100;
      //update data user
      memberRef.update({'point': newPoint});
    }
  }

  //REDEEM POINT
  Future redeemPoint(String uid, int point, int noteCount) async {
    await _firestore.collection('user').doc(uid).update({
      'point': point,
      'notes_count': noteCount,
    });
  }

  //EDIT PHOTO
  Future editImage(File image) async {
    final _userUid = _auth.currentUser!;

    try {
      final userId = FirebaseAuth.instance.currentUser!.uid;
      final ref = FirebaseStorage.instance
          .ref()
          .child('profile_images')
          .child('${userId}_${DateTime.now().toIso8601String()}');

      await ref.putFile(image);
      final String urlImage = await ref.getDownloadURL();
      await _firestore.collection('user').doc(userId).update({
        'photo': urlImage,
      });
    } on FirebaseException catch (_) {
      return _userUid.photoURL ?? '';
    }
  }

  //EDIT PASSWORD
  Future editPassword(String newPassword) async {
    User? user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      try {
        await user.updatePassword(newPassword);
        print("Password berhasil diperbarui");
      } on FirebaseAuthException catch (e) {
        if (e.code == 'requires-recent-login') {
          print("User harus login ulang sebelum ganti password");
          // Di sini Anda harus memicu proses re-authentication
        } else {
          print("Error: ${e.message}");
        }
      }
    }
  }

  //Update userField note
  Future updateUserFieldNote(ProfileModel userData) async {
    UserFieldModel newUserField = UserFieldModel(
      userId: userData.userId!,
      username: userData.username,
      email: userData.email,
      job: userData.job,
      photo: userData.photo,
      fcmToken: userData.fcmToken!,
    );
    UserFieldModel newMemberField = UserFieldModel(
      userId: userData.userId!,
      username: userData.username,
      email: userData.email,
      job: userData.job,
      photo: userData.photo,
      fcmToken: userData.fcmToken!,
    );
    var noteData = await _firestore
        .collection('notes')
        .get()
        .then(
          (value) => value.docs.map((e) {
            return NoteModel.fromJson(e.id, e.data());
          }).toList(),
        );
    List<NoteModel> listNoteMember = [];
    // Role OWNER
    for (var i = 0; i < noteData.length; i++) {
      var noteModelData = noteData[i];
      if (noteModelData.userId == userData.userId!) {
        await _firestore.collection('notes').doc(noteModelData.noteId).update({
          'owner': newUserField.toJson(),
        });
        continue;
      }
      for (var j = 0; j < noteModelData.member.length; j++) {
        var memberNote = noteModelData.member[j];
        if (memberNote.userId == userData.userId!) {
          listNoteMember.add(noteModelData);
          continue;
        }
      }
    }
    // Role MEMBER
    for (var i = 0; i < listNoteMember.length; i++) {
      final noteId = listNoteMember[i].noteId;
      List<UserFieldModel> listOfMember = listNoteMember[i].member;
      for (var j = 0; j < listOfMember.length; j++) {
        var memberData = listOfMember[j];
        if (memberData.userId == userData.userId!) {
          listOfMember.removeAt(j);
          listOfMember.add(newMemberField);
          await _firestore.collection('notes').doc(noteId).update({
            'member': listOfMember.map(
              (e) => {
                'user_id': e.userId,
                'username': e.username,
                'email': e.email,
                'job': e.job,
                'photo': e.photo,
                'fcm_token': e.fcmToken,
              },
            ),
          });
          continue;
        }
      }
    }
  }

  //Update userField invitation member
  Future updateUserFieldInvitation(ProfileModel userData) async {
    var listOfInvitation = await _firestore
        .collection('invitation')
        .get()
        .then(
          (value) => value.docs.map((e) {
            return InvitationModel.fromJson(e.id, e.data());
          }).toList(),
        );
    for (var i = 0; i < listOfInvitation.length; i++) {
      var invData = listOfInvitation[i];
      if (invData.sender.userId == userData.userId!) {
        await _firestore
            .collection('invitation')
            .doc(invData.invitationId)
            .update({
              'sender': {
                'user_id': userData.userId,
                'username': userData.username,
                'email': userData.email,
                'job': userData.job,
                'photo': userData.photo,
                'fcm_token': userData.fcmToken,
              },
            });
        continue;
      }
      if (invData.member.userId == userData.userId!) {
        await _firestore
            .collection('invitation')
            .doc(invData.invitationId)
            .update({
              'member': {
                'user_id': userData.userId,
                'username': userData.username,
                'email': userData.email,
                'job': userData.job,
                'photo': userData.photo,
                'fcm_token': userData.fcmToken,
              },
            });
        continue;
      }
    }
  }

  //Update userField report user_data
  Future updateUserFieldReport(ProfileModel userData) async {
    UserFieldModel newUserField = UserFieldModel(
      userId: userData.userId!,
      username: userData.username,
      email: userData.email,
      job: userData.job,
      photo: userData.photo,
      fcmToken: userData.fcmToken!,
    );
    var listOfReport = await _firestore
        .collection('report')
        .get()
        .then(
          (value) => value.docs.map((e) {
            return ReportModel.fromJson(e.id, e.data());
          }).toList(),
        );
    for (var i = 0; i < listOfReport.length; i++) {
      var reportData = listOfReport[i];
      if (reportData.userData.userId == userData.userId!) {
        await _firestore.collection('report').doc(reportData.reportId).update({
          'user_data': newUserField.toJson(),
        });
      }
    }
  }

  // update userfield team member
  Future updateUserFieldTeam(ProfileModel userData) async {
    UserFieldModel newUserField = UserFieldModel(
      userId: userData.userId!,
      username: userData.username,
      email: userData.email,
      job: userData.job,
      photo: userData.photo,
      fcmToken: userData.fcmToken!,
    );
    // UserFieldModel newMemberField = UserFieldModel(
    //   userId: userData.userId!,
    //   username: userData.username,
    //   email: userData.email,
    //   job: userData.job,
    //   photo: userData.photo,
    //   fcmToken: userData.fcmToken!,
    // );
    var teamResponse = await _firestore
        .collection('team')
        .get()
        .then(
          (value) => value.docs.map((e) {
            return TeamModel.fromJson(e.id, e.data());
          }).toList(),
        );
    List<TeamModel> listTeamMember = [];
    // Role OWNER
    for (var i = 0; i < teamResponse.length; i++) {
      var teamModelData = teamResponse[i];
      if (teamModelData.ownerId == userData.userId!) {
        await _firestore.collection('team').doc(teamModelData.teamId).update({
          'owner': newUserField.toJson(),
        });
        continue;
      }
      for (var j = 0; j < teamModelData.member.length; j++) {
        var memberTeam = teamModelData.member[j];
        if (memberTeam.userId == userData.userId!) {
          listTeamMember.add(teamModelData);
          continue;
        }
      }
    }
    // Role MEMBER
    for (var i = 0; i < listTeamMember.length; i++) {
      final teamId = listTeamMember[i].teamId;
      List<UserFieldModel> listOfMember = listTeamMember[i].member;
      for (var j = 0; j < listOfMember.length; j++) {
        var memberData = listOfMember[j];
        if (memberData.userId == userData.userId!) {
          listOfMember.removeAt(j);
          listOfMember.add(newUserField);
          await _firestore.collection('team').doc(teamId).update({
            'member': listOfMember.map(
              (e) => {
                'user_id': e.userId,
                'username': e.username,
                'email': e.email,
                'job': e.job,
                'photo': e.photo,
                'fcm_token': e.fcmToken,
              },
            ),
          });
          continue;
        }
      }
    }
  }
}
