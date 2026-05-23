import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../datasources/task_firebase.dart';
import '../../model/task_model.dart';

part 'task_member_event.dart';
part 'task_member_state.dart';
part 'task_member_bloc.freezed.dart';

class TaskMemberBloc extends Bloc<TaskMemberEvent, TaskMemberState> {
  final TaskFirebase _taskFirebase = TaskFirebase();
  TaskMemberBloc() : super(_Initial()) {
    on<_OnFetch>((event, emit) async {
      emit(const TaskMemberState.loading());
      final response = await _taskFirebase.getTask();
      try {
        final result = response.where((element) {
          if (element.memberId == event.memberId &&
              element.noteId == event.noteId) {
            return true;
          }
          return false;
        }).toList();
        emit(TaskMemberState.success(result));
      } on FirebaseException catch (e) {
        emit(TaskMemberState.error(e.toString()));
      }
    });
    on<_OnGetTaskOnly>((event, emit) async {
      emit(const TaskMemberState.loading());
      final response = await _taskFirebase.getTask();
      try {
        final result = response.where((element) {
          if (element.noteId == event.noteId) {
            return true;
          }
          return false;
        }).toList();
        emit(TaskMemberState.success(result));
      } on FirebaseException catch (e) {
        emit(TaskMemberState.error(e.toString()));
      }
    });

    on<_OnAddTask>((event, emit) async {
      emit(const TaskMemberState.loading());
      final request = TaskModel(
        file: null,
        isUploaded: false,
        memberId: event.request.memberId,
        memberName: event.request.memberName,
        noteId: event.request.noteId,
        task: event.request.task,
      );
      try {
        await _taskFirebase.postTask(request);

        emit(const TaskMemberState.successPost());
      } on FirebaseException catch (e) {
        emit(TaskMemberState.error(e.toString()));
      }
    });

    on<_OnGetTaskWhenMember>((event, emit) async {
      emit(const TaskMemberState.loading());
      final response = await _taskFirebase.getTaskWhenMember();
      try {
        final result = response
            .where((element) =>
                element.noteId == event.noteId)
            .toList();
        emit(TaskMemberState.success(result));
      } on FirebaseException catch (e) {
        emit(TaskMemberState.error(e.toString()));
      }
    });

    on<_OnUploadFileTask>((event, emit) async {
      emit(const TaskMemberState.loading());

      for (var i = 0; i < event.file.length; i++) {
        await _taskFirebase.uploadFileTask(
          event.taskId,
          event.file[i],
          event.fileName[i],
          event.noteId,
        );
      }
      emit(const TaskMemberState.successPost());
    });

    // delete file have uploaded
    on<_OnDeleteFileTask>((event, emit) async {
      emit(const TaskMemberState.loading());
      try {
        await _taskFirebase.deleteFileTask(event.fileId, event.taskId);
        emit(const TaskMemberState.successPost());
      } on FirebaseException catch (e) {
        emit(TaskMemberState.error(e.toString()));
      }
    });
    // update status
  }
}
