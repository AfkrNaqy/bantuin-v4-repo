part of 'note_detail_bloc.dart';

@freezed
class NoteDetailEvent with _$NoteDetailEvent {
  const factory NoteDetailEvent.started() = _Started;
  const factory NoteDetailEvent.onGetNoteDetail(String noteId) = _OnGetNoteDetail;
  const factory NoteDetailEvent.onUpdateStatus(String noteId) = _OnUpdateStatus;
  
}