part of 'team_detail_cubit.dart';

@freezed
class TeamDetailState with _$TeamDetailState {
  const factory TeamDetailState.initial() = _Initial;
  const factory TeamDetailState.loading() = _Loading;
  const factory TeamDetailState.success(TeamModel teamDetail) = _Success;
  const factory TeamDetailState.successPost() = _SuccessPost;
  const factory TeamDetailState.error(String message) = _Error;
}
