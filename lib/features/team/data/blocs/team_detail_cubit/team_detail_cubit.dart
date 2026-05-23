import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../models/team_model.dart';
import '../../datasources/team_firebase.dart';

part 'team_detail_state.dart';
part 'team_detail_cubit.freezed.dart';

class TeamDetailCubit extends Cubit<TeamDetailState> {
  final TeamFirebase _teamFirebase = TeamFirebase();
  TeamDetailCubit() : super(TeamDetailState.initial());

  Future<void> getTeamById(String id) async {
    emit(const _Loading());
    try {
      final response = await _teamFirebase.getTeamById(id);
      emit(_Success(response));
    } on FirebaseException catch (e) {
      emit(_Error(e.toString()));
    }
  }

  Future<void> editTim(String teamId, String newName, File? newImg) async {
    emit(const _Loading());
    try {
      if (newImg != null) {
        await _teamFirebase.putImageTeam(teamId, newImg);
      }
      await _teamFirebase.putTeam(teamId, newName);
      emit(_SuccessPost());
    } on FirebaseException catch (e) {
      emit(_Error(e.toString()));
    }
  }
}
