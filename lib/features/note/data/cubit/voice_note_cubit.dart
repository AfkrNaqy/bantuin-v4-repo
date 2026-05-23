import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'voice_note_state.dart';
part 'voice_note_cubit.freezed.dart';

class VoiceNoteCubit extends Cubit<VoiceNoteState> {
  VoiceNoteCubit() : super(VoiceNoteState.initial());
  void onListening() {
    emit(VoiceNoteState.loading());
  }

  void onFinish() {
    emit(VoiceNoteState.successListening());
  }

  void onAddNote() {
    emit(VoiceNoteState.success());
  }
}
