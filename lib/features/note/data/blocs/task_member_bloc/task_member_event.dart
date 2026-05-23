part of 'task_member_bloc.dart';

@freezed
class TaskMemberEvent with _$TaskMemberEvent {
  const factory TaskMemberEvent.started() = _Started;
  const factory TaskMemberEvent.onFetch(String memberId, String noteId) =
      _OnFetch;
  const factory TaskMemberEvent.onGetTaskOnly(String noteId) = _OnGetTaskOnly;
  const factory TaskMemberEvent.onAddTask(TaskModel request) = _OnAddTask;
  const factory TaskMemberEvent.onGetTaskWhenMember(String noteId) =
      _OnGetTaskWhenMember;
  const factory TaskMemberEvent.onUploadFileTask(String taskId, List<File> file,
      List<String> fileName, String noteId) = _OnUploadFileTask;
  const factory TaskMemberEvent.onDeleteFileTask(String taskId, int fileId) =
      _OnDeleteFileTask;
}
