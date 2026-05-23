import 'dart:async';

import 'package:bantuin_app_v4/features/team/data/models/column_detail_model.dart';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../note/data/datasources/note_firebase.dart';
import '../../../../note/data/model/note_model.dart';
import '../../datasources/team_firebase.dart';

part 'column_state.dart';
part 'column_cubit.freezed.dart';

class ColumnCubit extends Cubit<ColumnState> {
  final TeamFirebase _teamFirebase = TeamFirebase();
  final NoteFirebase _noteFirebase = NoteFirebase();
  ColumnCubit() : super(const ColumnState.initial());

  Future<void> fetchColumn(String teamId) async {
    emit(const _Loading());
    try {
      List<ColumnModel> listColumnTeam = [];
      final responseListColumn = await _teamFirebase.getColumn();
      final resultNote = await _noteFirebase.fetchNote();
      for (var i = 0; i < responseListColumn.length; i++) {
        var columnData = responseListColumn[i];
        if (columnData.teamId == teamId) {
          List<NoteModel> listOfNote = [];
          for (var n = 0; n < resultNote.length; n++) {
            var noteData = resultNote[n];
            if (noteData.columnId == null) {
              continue;
            } else if (noteData.columnId! == columnData.columnId!) {
              listOfNote.add(noteData);
            }
          }
          var resultColumn = ColumnModel(
            columnDetail: columnData,
            listOfNote: listOfNote,
          );
          listColumnTeam.add(resultColumn);
        }
      }
      emit(_Success(listColumnTeam));
    } on FirebaseException catch (e) {
      emit(_Error(e.toString()));
    }
  }

  Future<void> createColumn(String name, String teamId) async {
    emit(const _Loading());
    try {
      await _teamFirebase.addColumnTeam(name, teamId);
      fetchColumn(teamId);
      emit(const _SuccessPost());
    } on FirebaseException catch (e) {
      emit(_Error(e.toString()));
    }
  }

  Future<void> editColumn(String columnId, String newColumn) async {
    emit(const _Loading());
    try {
      await _teamFirebase.putColumnTeam(columnId, newColumn);
      // fetchColumn(teamId);
      emit(const _SuccessPost());
    } on FirebaseException catch (e) {
      emit(_Error(e.toString()));
    }
  }

  Future<void> deleteColumn(String columnId) async {
    emit(const _Loading());
    try {
      await _teamFirebase.deleteColumnTeam(columnId);
      final response = await _noteFirebase.fetchNote();
      List<NoteModel> listNote = response.where((element) {
        if (element.columnId != null) {
          if (element.columnId! == columnId) {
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
      // fetchColumn(teamId);
      emit(const _SuccessPost());
    } on FirebaseException catch (e) {
      emit(_Error(e.toString()));
    }
  }
}
