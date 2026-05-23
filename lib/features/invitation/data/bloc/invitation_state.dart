part of 'invitation_bloc.dart';

@freezed
class InvitationState with _$InvitationState {
  const factory InvitationState.initial() = _Initial;
  const factory InvitationState.loading() = _Loading;
  const factory InvitationState.success(List<InvitationModel> invitation) = _Success;
  const factory InvitationState.error(String error) = _Error;
}
