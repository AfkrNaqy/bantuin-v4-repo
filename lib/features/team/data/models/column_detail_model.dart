import 'package:bantuin_app_v4/features/note/data/model/note_model.dart';

class ColumnModel {
  final ColumnDetailModel columnDetail;
  final List<NoteModel> listOfNote;

  ColumnModel({required this.columnDetail, required this.listOfNote});
}

class ColumnDetailModel {
  final String? columnId;
  final String name;
  final String teamId;

  ColumnDetailModel({this.columnId, required this.name, required this.teamId});

  ColumnDetailModel copyWith({String? columnId, String? name, String? teamId}) {
    return ColumnDetailModel(
      columnId: columnId ?? this.columnId,
      name: name ?? this.name,
      teamId: teamId ?? this.teamId,
    );
  }

  factory ColumnDetailModel.fromJson(
    String columnId,
    Map<String, dynamic> json,
  ) {
    return ColumnDetailModel(
      columnId: columnId,
      name: json['name'],
      teamId: json['team_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'team_id': teamId};
  }
}
