class FileTaskModel {
  final int id;
  final String fileName;
  final String fileUrl;
  final String memberName;

  FileTaskModel({
    required this.id,
    required this.fileName,
    required this.fileUrl,
    required this.memberName,
  });

  factory FileTaskModel.fromJson(Map<String, dynamic> json) => FileTaskModel(
        id: json['id'],
        fileName: json['file_name'],
        fileUrl: json['file_url'],
        memberName: json['member_name'],
      );
  Map<String, dynamic> toJson() => {
        'id': id,
        'file_name': fileName,
        'file_url': fileUrl,
        'member_name': memberName,
      };
}
