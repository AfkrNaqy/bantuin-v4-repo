part of 'profile_bloc.dart';

@freezed
class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.onStarted() = _OnStarted;
  const factory ProfileEvent.onGetUserById(String userId) = _OnGetUserById;
  const factory ProfileEvent.onEditProfile(ProfileModel user) = _OnEditProfile;
  const factory ProfileEvent.onEditPassword(String newPassword) = _OnEditPassword;
  const factory ProfileEvent.onEditImage(File file) = _OnEditImage;
  const factory ProfileEvent.onNoteReduction() = _OnNoteReduction;
  const factory ProfileEvent.onAddPoint() = _OnAddPoint;
}
