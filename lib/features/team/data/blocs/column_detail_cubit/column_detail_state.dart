part of 'column_detail_cubit.dart';

@freezed
class ColumnDetailState with _$ColumnDetailState {
  const factory ColumnDetailState.initial() = _Initial;
  const factory ColumnDetailState.loading() = _Loading;
  const factory ColumnDetailState.success(List<ColumnDetailModel> listOfColumn) = _Success;
  const factory ColumnDetailState.error(String message) = _Error;
}
