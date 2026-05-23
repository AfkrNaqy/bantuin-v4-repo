part of 'note_bloc.dart';

@freezed
class NoteState with _$NoteState {
  const factory NoteState.initial() = _Initial;
  const factory NoteState.loading() = _Loading;
  const factory NoteState.successPost() = _SuccessPost;
  const factory NoteState.success(
      List<NoteModel> noteModel, ProfileModel userData) = _Success;
  const factory NoteState.upcomingNote(List<NoteModel> upcomingNote) =
      _UpcomingNote;
  const factory NoteState.passedNote(List<NoteModel> passedNote) = _PassedNote;
  const factory NoteState.error(String message) = _Error;
}
