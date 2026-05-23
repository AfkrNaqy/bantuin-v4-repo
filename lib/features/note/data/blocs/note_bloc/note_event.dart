part of 'note_bloc.dart';

@freezed
class NoteEvent with _$NoteEvent {
  const factory NoteEvent.onFetch() = _OnFetch;
  const factory NoteEvent.onFetchStream() = _OnFetchStream;
  const factory NoteEvent.onGetNoteByDate() = _OnGetNoteByDate;
  const factory NoteEvent.onCreateNote(
      NoteModel requestNote, List<String> emails) = _OnCreateNote;
  const factory NoteEvent.onEditNote(
          NoteModel requestNote, String id, List<String> emails) =
      _OnEditNote;
  const factory NoteEvent.onCompleteNote(String id) = _OnCompleteNote;
  const factory NoteEvent.onDeleteMember(String noteId, String memberId) =
      _OnDeleteMember;
  const factory NoteEvent.onDeleteNote(String idNote, String message) =
      _OnDeleteNote;
  const factory NoteEvent.onAddMemberData(
      String noteId, UserFieldModel memberData) = _OnAddMemberData;
}
