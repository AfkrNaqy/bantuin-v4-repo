part of 'voice_note_cubit.dart';

@freezed
class VoiceNoteState with _$VoiceNoteState {
  const factory VoiceNoteState.initial() = _Initial;
  const factory VoiceNoteState.loading() = _Loading;
  const factory VoiceNoteState.successListening() = _SuccessListening;
  const factory VoiceNoteState.success() = _Success;
}
