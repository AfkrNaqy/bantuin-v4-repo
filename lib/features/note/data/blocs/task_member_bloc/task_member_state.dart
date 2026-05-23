part of 'task_member_bloc.dart';

@freezed
class TaskMemberState with _$TaskMemberState {
  const factory TaskMemberState.initial() = _Initial;
  const factory TaskMemberState.loading() = _Loading;
  const factory TaskMemberState.success(List<TaskModel> listOfTask) = _Success;
  // const factory TaskMemberState.successFile(List<FileTaskModel> listOfTask) = _SuccessFile;
  const factory TaskMemberState.successPost() = _SuccessPost;
  const factory TaskMemberState.error(String message) = _Error;
}
