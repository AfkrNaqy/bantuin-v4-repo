
import 'file_task_model.dart';

class TaskModel {
  final String? taskId;
  final List<FileTaskModel>? file;
  final bool? isUploaded;
  final String memberId;
  final String memberName;
  final String noteId;
  final String task;

  TaskModel({
    this.taskId,
    this.file,
    this.isUploaded,
    required this.memberId,
    required this.memberName,
    required this.noteId,
    required this.task,
  });

  TaskModel copyWith({
    String? taskId,
    List<FileTaskModel>? file,
    bool? isUploaded,
    String? memberId,
    String? memberName,
    String? noteId,
    String? task,
  }) {
    return TaskModel(
      file: file ?? this.file,
      memberId: memberId ?? this.memberId,
      isUploaded: isUploaded ?? this.isUploaded,
      memberName: memberName ?? this.memberName,
      noteId: noteId ?? this.noteId,
      task: task ?? this.task,
    );
  }

  factory TaskModel.fromJson(String id, Map<String, dynamic> json) => TaskModel(
        taskId: id,
        file: json['file'] == null
            ? []
            : (json['file'] as List)
                .map((e) => FileTaskModel.fromJson(e))
                .toList(),
        isUploaded: json["is_uploaded"] ?? false,
        memberId: json["member_id"],
        memberName: json["member_name"],
        noteId: json["note_id"],
        task: json["task"],
      );

  Map<String, dynamic> toJson() => {
        // "file": file!
        //     .map(
        //       (e) => e.toJson(),
        //     )
        //     .toList(),
        "is_uploaded": isUploaded,
        "member_id": memberId,
        "member_name": memberName,
        "note_id": noteId,
        "task": task,
      };
}
