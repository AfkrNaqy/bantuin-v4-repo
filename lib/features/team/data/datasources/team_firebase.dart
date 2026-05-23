import 'dart:io';

import 'package:bantuin_app_v4/features/invitation/data/datasources/invitation_firebase.dart';
import 'package:bantuin_app_v4/features/team/data/models/column_detail_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../../../note/data/model/note_model.dart';
import '../../../profile/data/models/user_field_model.dart';
import '../models/team_model.dart';

class TeamFirebase {
  final _firestore = FirebaseFirestore.instance;
  final _invitationFirebase = InvitationFirebase();
  // Team Firebase
  Future<List<TeamModel>> fetchTeam() async {
    try {
      final response = await _firestore.collection('team').get();
      final result = response.docs
          .map((e) => TeamModel.fromJson(e.id, e.data()))
          .toList();
      return result;
    } catch (e) {
      rethrow;
    }
  }

  Future<TeamModel> getTeamById(String teamId) async {
    try {
      final response = await _firestore.collection('team').doc(teamId).get();
      final result = TeamModel.fromJson(response.id, response.data()!);
      return result;
    } on FirebaseException catch (_) {
      rethrow;
    }
  }

  Future<String> postTeam(TeamModel teamDetail) async {
    try {
      final response = await _firestore
          .collection('team')
          .add(teamDetail.toJson());
      return response.id;
    } on FirebaseException catch (_) {
      rethrow;
    }
  }

  Future putTeam(String teamId, String newName) async {
    try {
      await _firestore.collection('team').doc(teamId).update({'name': newName});
    } catch (e) {
      rethrow;
    }
  }

  Future deleteTeam(String teamId) async {
    try {
      await _firestore.collection('team').doc(teamId).delete();
      await _invitationFirebase.deleteInvitation(teamId);
    } catch (e) {
      rethrow;
    }
  }

  Future<String> putImageTeam(String teamId, File image) async {
    try {
      final ref = FirebaseStorage.instance
          .ref()
          .child('profile_images')
          .child('${teamId}_${DateTime.now().toIso8601String()}');

      await ref.putFile(image);
      final String urlImage = await ref.getDownloadURL();
      await _firestore.collection('team').doc(teamId).update({'img': urlImage});
      return urlImage;
    } on FirebaseException catch (_) {
      rethrow;
    }
  }

  Future updateTeamMember(String teamId, List<UserFieldModel> member) async {
    try {
      await _firestore.collection('team').doc(teamId).update({
        'member': member.map((e) => e.toJson()),
      });
    } catch (e) {
      rethrow;
    }
  }

  // Column Team Firebase
  Future<List<ColumnDetailModel>> getColumn() async {
    try {
      final response = await _firestore.collection('column').get();
      final result = response.docs
          .map((e) => ColumnDetailModel.fromJson(e.id, e.data()))
          .toList();
      return result;
    } catch (e) {
      rethrow;
    }
  }

  Future addColumnTeam(String name, String teamId) async {
    try {
      await _firestore.collection('column').add({
        'name': name,
        'team_id': teamId,
      });
    } catch (e) {
      rethrow;
    }
  }

  Future putColumnTeam(String id, String newColumn) async {
    try {
      await _firestore.collection('column').doc(id).update({'name': newColumn});
    } catch (e) {
      rethrow;
    }
  }

  Future deleteColumnTeam(String id) async {
    try {
      await _firestore.collection('column').doc(id).delete();
    } catch (e) {
      rethrow;
    }
  }

  // Team Note Firebase
  Future<List<NoteModel>> getTeamNote() async {
    try {
      final response = await _firestore.collection('notes').get();
      final result = response.docs
          .map((e) => NoteModel.fromJson(e.id, e.data()))
          .toList();
      return result;
    } catch (e) {
      rethrow;
    }
  }

  Future addNoteTeam(NoteModel requestNote) async {
    try {
      await _firestore.collection('notes').add(requestNote.toJson());
    } catch (e) {
      rethrow;
    }
  }

  Future deleteNoteTeam(String noteId) async {
    try {
      await _firestore.collection('notes').doc(noteId).delete();
    } catch (e) {
      rethrow;
    }
  }

  Future editNoteTeam(String noteId, NoteModel noteRequest) async {
    try {
      await _firestore
          .collection('notes')
          .doc(noteId)
          .update(noteRequest.toJson());
    } catch (e) {
      rethrow;
    }
  }
}
