import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../note/data/blocs/note_bloc/note_bloc.dart';
import '../../../profile/data/datasources/profile_firebase.dart';
import '../../../profile/data/models/user_field_model.dart';
import '../../../team/data/blocs/team_cubit/team_cubit.dart';
import '../datasources/invitation_firebase.dart';
import '../models/invitation_model.dart';


part 'invitation_event.dart';
part 'invitation_state.dart';
part 'invitation_bloc.freezed.dart';

class InvitationBloc extends Bloc<InvitationEvent, InvitationState> {
  final InvitationFirebase _invitationFirebase = InvitationFirebase();
  final ProfileFirebase _profileFirebase = ProfileFirebase();
  InvitationBloc() : super(_Initial()) {
    on<_OnFetch>((event, emit) async {
      emit(const InvitationState.loading());
      final userData = await _profileFirebase.getUser();
      final memberId = userData.userId;
      try {
        final response = await _invitationFirebase.fetchInvitation();
        final result = response
            .where(
              (element) =>
                  element.member.userId == memberId! &&
                  element.isSelect == false,
            )
            .toList();
        emit(InvitationState.success(result));
      } on FirebaseException catch (e) {
        emit(InvitationState.error(e.toString()));
      }
    });

    on<_OnConfirm>((event, emit) async {
      emit(const InvitationState.loading());
      try {
        if (event.action == 'terima') {
          final invitationData =
              await _invitationFirebase.getInvitationById(event.invId);
          if (invitationData.noteId != null) {
            NoteBloc().add(NoteEvent.onAddMemberData(
                invitationData.noteId!, invitationData.member));
          } else if (invitationData.teamId != null) {
            TeamCubit()
                .addMemberData(invitationData.teamId!, invitationData.member);
          }
        }
        await _invitationFirebase.confirmInvitation(event.action, event.invId);
      } on FirebaseException catch (e) {
        emit(InvitationState.error(e.toString()));
      }
    });

    on<_OnSendInvitation>((event, emit) async {
      emit(const InvitationState.loading());
      try {
        List<InvitationModel> listOfInvitationRequest = [];
        for (var i = 0; i < event.memberEmails.length; i++) {
          final memberEmail = event.memberEmails[i];
          final userDataResponse =
              await _profileFirebase.getUserByEmail(memberEmail);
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
            message: 'mengirim anda sebuah catatan',
            member: memberData,
            noteId: event.noteId,
            note: event.subject,
            sender: event.senderData,
          );

          listOfInvitationRequest.add(request);
        }
        for (var i = 0; i < listOfInvitationRequest.length; i++) {
          await _invitationFirebase
              .sendInvitationMember(listOfInvitationRequest[i]);
        }
        const InvitationEvent.onFetch();
      } on FirebaseException catch (e) {
        emit(InvitationState.error(e.toString()));
      }
    });
  }
}
