part of 'team_note_cubit.dart';

@freezed
class TeamNoteState with _$TeamNoteState {
  const factory TeamNoteState.initial() = _Initial;
  const factory TeamNoteState.loading() = _Loading;
  const factory TeamNoteState.success(
      List<NoteModel> listOfNote, ProfileModel userData) = _Success;
  const factory TeamNoteState.successPost() = _SuccessPost;
  const factory TeamNoteState.error(String message) = _Error;
}
