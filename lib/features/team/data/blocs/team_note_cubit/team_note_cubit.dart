import 'package:bantuin_app_v4/features/profile/data/bloc/profile_bloc.dart';
import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../note/data/datasources/note_firebase.dart';
import '../../../../note/data/datasources/report_firebase.dart';
import '../../../../note/data/model/note_model.dart';
import '../../../../note/data/model/report_model.dart';
import '../../../../profile/data/datasources/profile_firebase.dart';
import '../../../../profile/data/models/profile_model.dart';
import '../../../../profile/data/models/user_field_model.dart';

part 'team_note_state.dart';
part 'team_note_cubit.freezed.dart';

class TeamNoteCubit extends Cubit<TeamNoteState> {
  // final TeamFirebase _teamFirebase = TeamFirebase();
  final NoteFirebase _noteFirebase = NoteFirebase();
  final ProfileFirebase _profileFirebase = ProfileFirebase();
  final ReportFirebase _reportFirebase = ReportFirebase();
  TeamNoteCubit() : super(const TeamNoteState.initial());

  Future<void> fetchTeamNote(String teamId) async {
    try {
      final response = await _noteFirebase.fetchNote();
      final profileResponse = await _profileFirebase.getUser();
      final listNoteTeam = response
          .where((element) => element.teamId! == teamId)
          .toList();
      emit(_Success(listNoteTeam, profileResponse));
    } on FirebaseException catch (e) {
      emit(_Error(e.toString()));
    }
  }

  Future<void> createTeamNote(NoteModel formRequest) async {
    emit(const _Loading());

    try {
      final noteRef = await _noteFirebase.getNoteId();
      final profileResponse = await _profileFirebase.getUser();
      // OWNER DATA
      final ownerData = UserFieldModel(
        userId: profileResponse.userId!,
        username: profileResponse.username,
        email: profileResponse.email,
        job: profileResponse.job,
        photo: profileResponse.photo,
        fcmToken: profileResponse.fcmToken!,
      );

      final noteRequest = NoteModel(
        subject: formRequest.subject,
        description: formRequest.description,
        eventDate: formRequest.eventDate,
        reminder: formRequest.reminder,
        ringtoneId: formRequest.ringtoneId,
        ringtone: formRequest.ringtone,
        noteType: formRequest.noteType,
        member: formRequest.member,
        status: formRequest.status,
        teamId: formRequest.teamId,
        columnId: formRequest.columnId,
        owner: ownerData,
        userId: profileResponse.userId!,
      );
      if (profileResponse.notesCount > 0) {
        try {
          await _noteFirebase.postNote(
            noteRef,
            noteRequest,
            ownerData.fcmToken,
          );
          // Mengurangi poin dari user
          // const ProfileEvent.onNoteReduction();
          emit(const _SuccessPost());
        } on FirebaseException catch (e) {
          emit(_Error(e.toString()));
          rethrow;
        }
      } else {
        emit(_Error('Maaf kuota catatan anda habis'));
      }
    } catch (e) {
      emit(_Error(e.toString()));
    }
  }

  Future<void> deleteTeamNote(String noteId) async {
    emit(const _Loading());
    try {
      await _noteFirebase.deleteNote(noteId);
      emit(const _SuccessPost());
    } catch (e) {
      emit(_Error(e.toString()));
    }
  }

  Future<void> updateNote(String noteId, NoteModel noteReqeust) async {
    emit(const _Loading());
    final profileResponse = await _profileFirebase.getUser();
    final ownerData = UserFieldModel(
      userId: profileResponse.userId!,
      username: profileResponse.username,
      email: profileResponse.email,
      job: profileResponse.job,
      photo: profileResponse.photo,
      fcmToken: profileResponse.fcmToken!,
    );
    final newNoteData = noteReqeust.copyWith(
      subject: noteReqeust.subject,
      description: noteReqeust.description,
      eventDate: noteReqeust.eventDate,
      reminder: noteReqeust.reminder,
      ringtoneId: noteReqeust.ringtoneId,
      ringtone: noteReqeust.ringtone,
      noteType: noteReqeust.noteType,
      status: noteReqeust.status,
      owner: ownerData,
      userId: profileResponse.userId,
    );
    final reportRequest = ReportModel(
      action: "mengubah catatan",
      createdAt: DateTime.now(),
      noteId: noteId,
      userData: ownerData,
    );
    try {
      await _noteFirebase.editNote(newNoteData, noteId, ownerData.fcmToken);
      await _reportFirebase.postReport(reportRequest);
      emit(const _SuccessPost());
    } on FirebaseException catch (e) {
      emit(_Error(e.toString()));
    }
  }
}
