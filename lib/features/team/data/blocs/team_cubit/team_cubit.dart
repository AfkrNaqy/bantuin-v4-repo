import 'dart:async';
import 'dart:io';
import 'package:bantuin_app_v4/features/profile/data/models/profile_model.dart';
import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../invitation/data/bloc/invitation_bloc.dart';
import '../../../../invitation/data/datasources/invitation_firebase.dart';
import '../../../../invitation/data/models/invitation_model.dart';
import '../../../../note/data/datasources/note_firebase.dart';
import '../../../../note/data/model/note_model.dart';
import '../../../../profile/data/datasources/profile_firebase.dart';
import '../../../../profile/data/models/user_field_model.dart';
import '../../models/team_model.dart';
import '../../datasources/team_firebase.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

part 'team_state.dart';
part 'team_cubit.freezed.dart';

class TeamCubit extends Cubit<TeamState> {
  final _teamFirebase = TeamFirebase();
  final _invFirebase = InvitationFirebase();
  final _profileFirebase = ProfileFirebase();
  final _noteFirebase = NoteFirebase();
  TeamCubit() : super(const TeamState.initial());

  Future<void> fetchTeam() async {
    emit(const _Loading());
    try {
      // User Data
      final profilResponse = await _profileFirebase.getUser();
      // Get Team
      List<TeamModel> listOfTeam = [];
      final response = await _teamFirebase.fetchTeam();
      for (var i = 0; i < response.length; i++) {
        var teamData = response[i];
        if (teamData.ownerId == profilResponse.userId!) {
          listOfTeam.add(teamData);
          continue;
        }
        for (var j = 0; j < teamData.member.length; j++) {
          var memberTeam = teamData.member[j];
          if (memberTeam.userId == profilResponse.userId!) {
            listOfTeam.add(teamData);
            continue;
          }
        }
      }
      emit(_Success(listOfTeam));
    } on FirebaseException catch (e) {
      emit(_Error(e.toString()));
    }
  }

  // CREATE TEAM
  Future<void> createTim(String teamName, List<String> emailMembers) async {
    emit(const _Loading());
    try {
      // GET OWNER DATA
      final userData = await _profileFirebase.getUser();
      final senderData = UserFieldModel(
        userId: userData.userId!,
        username: userData.username,
        email: userData.email,
        job: userData.job,
        photo: userData.photo,
        fcmToken: userData.fcmToken!,
      );
      // CREATE TIM
      final teamDetailRequest = TeamModel(
        name: teamName,
        ownerId: userData.userId!,
        ownerData: senderData,
        img:
            'https://cdn.pixabay.com/photo/2020/06/21/05/59/lady-5323329_1280.png',
        member: [],
      );
      final response = await _teamFirebase.postTeam(teamDetailRequest);

      // SEND INVITATION
      List<InvitationModel> listOfInvitationRequest = [];
      for (var i = 0; i < emailMembers.length; i++) {
        final memberEmail = emailMembers[i];
        final userDataResponse = await _profileFirebase.getUserByEmail(
          memberEmail,
        );
        UserFieldModel memberData = UserFieldModel(
          userId: userDataResponse.userId!,
          username: userDataResponse.username,
          email: userDataResponse.email,
          job: userDataResponse.job,
          photo: userDataResponse.photo,
          fcmToken: userDataResponse.fcmToken!,
        );

        final request = InvitationModel(
          action: 'netral',
          createdAt: DateTime.now(),
          isSelect: false,
          message: 'mengajak anda bergabung team',
          teamId: response,
          teamName: teamName,
          member: memberData,
          sender: senderData,
        );

        listOfInvitationRequest.add(request);
      }

      for (var i = 0; i < listOfInvitationRequest.length; i++) {
        await _invFirebase.sendInvitationMember(listOfInvitationRequest[i]);
      }

      fetchTeam();
    } on FirebaseException catch (e) {
      emit(_Error(e.toString()));
    }
  }

  // EDIT TEAM
  // Future<void> editTim(String teamId, String newName, File? newImg) async {
  //   emit(const _Loading());
  //   try {
  //     if (newImg != null) {
  //       await _teamFirebase.putImageTeam(teamId, newImg);
  //     }
  //     await _teamFirebase.putTeam(teamId, newName);
  //     fetchTeam();
  //   } on FirebaseException catch (e) {
  //     emit(_Error(e.toString()));
  //   }
  // }

  //EDIT TEAM IMAGE
  Future<void> editTeamImage(String teamId, File file) async {
    emit(const _Loading());
    try {
      await _teamFirebase.putImageTeam(teamId, file);
      fetchTeam();
    } on FirebaseException catch (e) {
      emit(_Error(e.toString()));
    }
  }

  // DELETE TEAM
  Future<void> deleteTeam(String teamId) async {
    emit(const _Loading());
    try {
      await _teamFirebase.deleteTeam(teamId);
      final response = await _noteFirebase.fetchNote();
      List<NoteModel> listNote = response.where((element) {
        if (element.teamId != null) {
          if (element.teamId! == teamId) {
            return true;
          }
        }
        return false;
      }).toList();
      if (listNote.isNotEmpty) {
        for (var i = 0; i < listNote.length; i++) {
          await _noteFirebase.deleteNote(listNote[i].noteId!);
        }
      }
      final responseColumn = await _teamFirebase.getColumn();
      for (var element in responseColumn) {
        if (element.teamId == teamId) {
          await _teamFirebase.deleteColumnTeam(element.columnId!);
        }
      }
      fetchTeam();
    } on FirebaseException catch (e) {
      emit(_Error(e.toString()));
    }
  }

  // ADD MEMBER
  Future<void> addMember(TeamModel teamModel, List<String> emailMembers) async {
    emit(const _Loading());
    try {
      final userData = await _profileFirebase.getUser();
      final senderData = UserFieldModel(
        userId: userData.userId!,
        username: userData.username,
        email: userData.email,
        job: userData.job,
        photo: userData.photo,
        fcmToken: userData.fcmToken!,
      );
      List<InvitationModel> listOfInvitationRequest = [];
      for (var i = 0; i < emailMembers.length; i++) {
        final memberEmail = emailMembers[i];
        final userDataResponse = await _profileFirebase.getUserByEmail(
          memberEmail,
        );
        UserFieldModel memberData = UserFieldModel(
          userId: userDataResponse.userId!,
          username: userDataResponse.username,
          email: userDataResponse.email,
          job: userDataResponse.job,
          photo: userDataResponse.photo,
          fcmToken: userDataResponse.fcmToken!,
        );

        final request = InvitationModel(
          action: 'netral',
          createdAt: DateTime.now(),
          isSelect: false,
          message: 'mengajak anda bergabung team',
          teamId: teamModel.teamId,
          teamName: teamModel.name,
          member: memberData,
          sender: senderData,
        );

        listOfInvitationRequest.add(request);
      }

      for (var i = 0; i < listOfInvitationRequest.length; i++) {
        await _invFirebase.sendInvitationMember(listOfInvitationRequest[i]);
      }
      fetchTeam();
    } on FirebaseException catch (e) {
      emit(_Error(e.toString()));
    }
  }

  // DELETE MEMBER
  Future<void> deleteMember(String teamId, String memberId) async {
    emit(const _Loading());
    try {
      final teamData = await _teamFirebase.getTeamById(teamId);
      final listOfMember = teamData.member;
      listOfMember.removeWhere((element) => element.userId == memberId);

      await _teamFirebase.updateTeamMember(teamId, listOfMember);
      fetchTeam();
    } on FirebaseException catch (e) {
      emit(_Error(e.toString()));
    }
  }

  // ADD DATA MEMBER AFTER CONFIRM
  Future<void> addMemberData(String teamId, UserFieldModel memberData) async {
    emit(const _Loading());
    try {
      final teamData = await _teamFirebase.getTeamById(teamId);
      List<UserFieldModel> oldListMember = teamData.member;
      oldListMember.add(memberData);
      await _teamFirebase.updateTeamMember(teamId, oldListMember);
      const InvitationEvent.onFetch();
      fetchTeam();
    } on FirebaseException catch (e) {
      emit(_Error(e.toString()));
    }
  }
}
