part of 'note_detail_bloc.dart';

@freezed
class NoteDetailState with _$NoteDetailState {
  const factory NoteDetailState.initial() = _Initial;
  const factory NoteDetailState.loading() = _Loading;
  const factory NoteDetailState.successPost() = _SuccessPost;
  const factory NoteDetailState.success(NoteModel noteDetail) = _Success;
  const factory NoteDetailState.error(String error) = _Error;
}
