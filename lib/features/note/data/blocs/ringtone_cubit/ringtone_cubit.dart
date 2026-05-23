import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../datasources/ringtone_firebase.dart';
import '../../model/ringtone_model.dart';


part 'ringtone_state.dart';
part 'ringtone_cubit.freezed.dart';

class RingtoneCubit extends Cubit<RingtoneState> {
  RingtoneCubit() : super(RingtoneState.initial());
  final RingtoneFirebase _ringtoneFirebase = RingtoneFirebase();

  Future<void> fetchRingtone() async {
    emit(RingtoneState.loading());
    final response = await _ringtoneFirebase.fetchRingtone();
    try {
      emit(RingtoneState.success(response));
    } catch (e) {
      emit(RingtoneState.error('Terjadi Kesalahan!!!'));
      rethrow;
    }
  }
}
