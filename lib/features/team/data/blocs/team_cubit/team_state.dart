part of 'team_cubit.dart';

@freezed
class TeamState with _$TeamState {
  const factory TeamState.initial() = _Initial;
  const factory TeamState.loading() = _Loading;
  const factory TeamState.success(List<TeamModel> listofTeam) = _Success;
  const factory TeamState.error(String message) = _Error;
}
