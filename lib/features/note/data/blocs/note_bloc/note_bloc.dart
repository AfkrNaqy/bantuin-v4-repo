import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../invitation/data/bloc/invitation_bloc.dart';
import '../../../../profile/data/bloc/profile_bloc.dart';
import '../../../../profile/data/datasources/profile_firebase.dart';
import '../../../../profile/data/models/profile_model.dart';
import '../../../../profile/data/models/user_field_model.dart';
import '../../datasources/note_firebase.dart';
import '../../datasources/report_firebase.dart';
import '../../model/note_model.dart';
import '../../model/report_model.dart';


part 'note_event.dart';
part 'note_state.dart';
part 'note_bloc.freezed.dart';

class NoteBloc extends Bloc<NoteEvent, NoteState> {
  final NoteFirebase _noteFire = NoteFirebase();
  final ProfileFirebase _profileFirebase = ProfileFirebase();
  final ReportFirebase _reportFirebase = ReportFirebase();
  // final TaskFirebase _taskFirebase = TaskFirebase();
  DateTime awalHariIni = DateTime(
      DateTime.now().year, DateTime.now().month, DateTime.now().day, 0, 0, 0);
  DateTime akhirHariIni = DateTime(DateTime.now().year, DateTime.now().month,
      DateTime.now().day, 23, 59, 59, 999, 999);
  String audioPath = '';

  NoteBloc() : super(_Initial()) {
    on<_OnFetch>((event, emit) async {
      emit(const NoteState.loading());
      final userData = await _profileFirebase.getUser();
      // List listOfAlarm = [];
      List<NoteModel> listOfNote = [];
      try {
        final response = await _noteFire.fetchNote();
        for (var i = 0; i < response.length; i++) {
          var ownerNote = response[i];
          if (ownerNote.userId == userData.userId!) {
            listOfNote.add(ownerNote);
            continue;
          }
          for (var j = 0; j < ownerNote.member.length; j++) {
            var memberNote = ownerNote.member[j];
            if (memberNote.userId == userData.userId!) {
              listOfNote.add(ownerNote);
              continue;
            }
          }
        }
        listOfNote.sort(
          (a, b) => a.eventDate.compareTo(b.eventDate),
        );
        emit(NoteState.success(listOfNote, userData));
      } on FirebaseException catch (e) {
        emit(NoteState.error(e.toString()));
        rethrow;
      }
    });

    on<_OnCreateNote>((event, emit) async {
      emit(const NoteState.loading());
      final userData = await _profileFirebase.getUser();
      final responseNoteRef = await _noteFire.getNoteId();
      // Begin create note firebase
      final userFieldData = UserFieldModel(
          userId: userData.userId!,
          username: userData.username,
          email: userData.email,
          job: userData.job,
          photo: userData.photo,
          fcmToken: userData.fcmToken!);

      final data = event.requestNote.copyWith(
        userId: userData.userId!,
        owner: userFieldData,
        files: [],
        status: '0%',
        noteType: 'personal',
        columnId: '',
        teamId: '',
      );
      // Begin create invitation
      if (event.emails.isNotEmpty) {
        InvitationBloc().add(InvitationEvent.onSendInvitation(
            responseNoteRef.id,
            event.requestNote.subject,
            userFieldData,
            event.emails));
      }
      // Post note to firebase
      if (userData.notesCount > 0) {
        try {
          _noteFire.postNote(responseNoteRef, data, userData.fcmToken!);
          // Mengurangi poin dari user
          // const ProfileEvent.onNoteReduction();
          emit(const NoteState.successPost());
        } on FirebaseException catch (e) {
          emit(NoteState.error(e.toString()));
          rethrow;
        }
      } else {
        emit(const NoteState.error('Maaf kuota catatan anda habis'));
      }
    });

    on<_OnEditNote>((event, emit) async {
      emit(const NoteState.loading());
      final userData = await _profileFirebase.getUser();
      // User field data
      final newUserData = event.requestNote.owner!;
      // final userFieldData = UserFieldModel(
      //     userId: userData.userId!,
      //     username: userData.username,
      //     email: userData.email,
      //     job: userData.job,
      //     photo: userData.photo,
      //     fcmToken: userData.fcmToken!);
      // Note Data
      // final data = NoteModel(
      //   subject: event.requestNote.subject,
      //   description: event.requestNote.description,
      //   eventDate: event.requestNote.eventDate,
      //   reminder: event.requestNote.reminder,
      //   ringtoneId: event.requestNote.ringtoneId,
      //   ringtone: event.requestNote.ringtone,
      //   member: [],
      //   status: '0%',
      //   noteType: event.requestNote.noteType,
      //   owner: userFieldData,
      //   userId: event.requestNote.userId,
      // );
      // Send invitation to new member
      if (event.emails.isNotEmpty) {
        InvitationBloc().add(InvitationEvent.onSendInvitation(
            event.id, event.requestNote.subject, newUserData, event.emails));
      }
      // Data report edit note
      final reportRequest = ReportModel(
        action: "mengubah catatan",
        createdAt: DateTime.now(),
        noteId: event.id,
        userData: newUserData,
      );
      try {
        await _noteFire.editNote(event.requestNote, event.id.toString(), userData.fcmToken!);
        await _reportFirebase.postReport(reportRequest);
        emit(const NoteState.successPost());
      } on FirebaseException catch (e) {
        emit(NoteState.error(e.toString()));
      }
    });

    on<_OnDeleteNote>((event, emit) async {
      emit(const NoteState.loading());
      // FIREBASE
      try {
        await _noteFire.deleteNote(event.idNote);
        emit(const NoteState.successPost());
      } on FirebaseException catch (e) {
        emit(NoteState.error(e.toString()));
        rethrow;
      }
    });

    //Selesaikan Catatan
    on<_OnCompleteNote>((event, emit) async {
      emit(const NoteState.loading());
      try {
        await _noteFire.completedNote(event.id, 'completed');
        final noteData = await _noteFire.getNoteById(event.id);
        final listMember = noteData.member;
        await _profileFirebase.addPointMember(listMember);
        emit(const NoteState.successPost());
      } on FirebaseException catch (e) {
        emit(NoteState.error(e.toString()));
      }
    });

    //Delete Member
    on<_OnDeleteMember>((event, emit) async {
      emit(const NoteState.loading());
      try {
        await _noteFire.deleteMember(event.noteId, event.memberId);
        emit(const NoteState.successPost());
      } on FirebaseException catch (e) {
        emit(NoteState.error(e.toString()));
      }
    });

    //Add member data when confirm invitation
    on<_OnAddMemberData>((event, emit) async {
      emit(const NoteState.loading());
      try {
        await _noteFire.addDataMember(event.noteId, event.memberData);
        const InvitationEvent.onFetch();
        // emit(const NoteState.requestSuccess('Berhasil mengubah catatan'));
        emit(const NoteState.successPost());
      } on FirebaseException catch (e) {
        emit(NoteState.error(e.toString()));
      }
    });
  }
}
