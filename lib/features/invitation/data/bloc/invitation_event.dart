part of 'invitation_bloc.dart';

@freezed
class InvitationEvent with _$InvitationEvent {
  const factory InvitationEvent.onFetch() = _OnFetch;
  const factory InvitationEvent.onConfirm(String invId, String action)=
      _OnConfirm;
  const factory InvitationEvent.onSendInvitation(String noteId, String subject,UserFieldModel senderData , List<String> memberEmails)=
      _OnSendInvitation;
}
