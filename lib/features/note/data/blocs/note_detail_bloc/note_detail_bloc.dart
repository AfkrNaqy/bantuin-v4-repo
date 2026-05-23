import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../datasources/note_firebase.dart';
import '../../datasources/task_firebase.dart';
import '../../model/note_model.dart';
import '../../model/task_model.dart';

part 'note_detail_event.dart';
part 'note_detail_state.dart';
part 'note_detail_bloc.freezed.dart';

class NoteDetailBloc extends Bloc<NoteDetailEvent, NoteDetailState> {
  final _noteFire = NoteFirebase();
  final _taskFirebase = TaskFirebase();
  NoteDetailBloc() : super(_Initial()) {
    on<_OnGetNoteDetail>((event, emit) async {
      // TODO: implement event handler
      emit(const NoteDetailState.loading());
      try {
        final response = await _noteFire.getNoteById(event.noteId);
        emit(NoteDetailState.success(response));
      } on FirebaseException catch (e) {
        emit(NoteDetailState.error(e.toString()));
      }
    });

    on<_OnUpdateStatus>((event, emit) async {
      // TODO: implement event handler
      emit(const NoteDetailState.loading());
      try {
        final responseTask = await _taskFirebase.getTask();
        final listTask = responseTask
            .where(
              (element) => element.noteId == event.noteId,
            )
            .map((e) => e)
            .toList();
        List<TaskModel> completedTasks = [];
        if (listTask.isEmpty) {
          add(NoteDetailEvent.onGetNoteDetail(event.noteId));
        } else {
          for (var i = 0; i < listTask.length; i++) {
            final taskData = listTask[i];
            if (taskData.isUploaded!) {
              completedTasks.add(taskData);
            }
          }
          var persentageOfTask = 100 / listTask.length;
          var totalPersentage = persentageOfTask * completedTasks.length;
          final totalStatus = "${totalPersentage.toStringAsFixed(0)}%";
          await _noteFire.updateNoteStatus(totalStatus, event.noteId);
          add(NoteDetailEvent.onGetNoteDetail(event.noteId));
        }
      } on FirebaseException catch (e) {
        emit(NoteDetailState.error(e.toString()));
      }
    });
  }
}
