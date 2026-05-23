part of 'column_cubit.dart';

@freezed
class ColumnState with _$ColumnState {
  const factory ColumnState.initial() = _Initial;
  const factory ColumnState.loading() = _Loading;
  const factory ColumnState.success(List<ColumnModel> listOfColumn) = _Success;
  const factory ColumnState.successPost() = _SuccessPost;
  const factory ColumnState.error(String message) = _Error;
}
