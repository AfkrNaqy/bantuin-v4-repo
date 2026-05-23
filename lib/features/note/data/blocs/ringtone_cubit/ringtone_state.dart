part of 'ringtone_cubit.dart';

@freezed
class RingtoneState with _$RingtoneState {
  const factory RingtoneState.initial() = _Initial;
  const factory RingtoneState.loading() = _Loading;
  const factory RingtoneState.success(List<RingtoneModel> Ringtones) = _Success;
  const factory RingtoneState.error(String message) = _Error;
}
