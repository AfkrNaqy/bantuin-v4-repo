import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../../../profile/data/datasources/profile_firebase.dart';
import '../../../profile/data/models/user_field_model.dart';
import '../model/file_task_model.dart';
import '../model/report_model.dart';
import '../model/task_model.dart';
import 'report_firebase.dart';

class TaskFirebase {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final ProfileFirebase _profileFirebase = ProfileFirebase();
  final ReportFirebase _reportFirebase = ReportFirebase();

  Future postTask(TaskModel task) async {
    // final postDocs = FirebaseFirestore.instance.collection("task").doc();
    try {
      await _firestore.collection("task_member").add(task.toJson());
    } on FirebaseException catch (_) {
      rethrow;
    }
    // await postDocs.set(task.toJson());
  }

  Future<List<TaskModel>> getTask() async {
    try {
      final response = await _firestore.collection('task_member').get();
      final data = response.docs
          .map((e) => TaskModel.fromJson(e.id, e.data()))
          .toList();
      return data;
    } on FirebaseException catch (_) {
      rethrow;
    }
  }

  Future deleteTask(String noteId) async {
    try {
      final listTask = await getTask();
      for (var element in listTask) {
        if (element.noteId == noteId) {
          await _firestore
              .collection('task_member')
              .doc(element.taskId)
              .delete();
        }
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<List<TaskModel>> getTaskWhenMember() async {
    final userId = await _profileFirebase.getUser();
    try {
      final response = await _firestore.collection('task_member').get();
      final result = response.docs
          .map((e) => TaskModel.fromJson(e.id, e.data()))
          .where((element) => element.memberId == userId.userId!)
          .toList();
      return result;
    } on FirebaseException catch (_) {
      rethrow;
    }
  }

  Future uploadFileTask(
    String taskId,
    File file,
    String fileName,
    String noteId,
  ) async {
    final taskRef = _firestore.collection('task_member').doc(taskId);
    final userId = FirebaseAuth.instance.currentUser!.uid;
    final response = await _firestore
        .collection('task_member')
        .doc(taskId)
        .get();
    // BEGIN DATA TASK MEMBER
    final data = TaskModel.fromJson(response.id, response.data()!);
    // UPLOAD FILE TO STORAGE
    final ref = FirebaseStorage.instance
        .ref()
        .child('note_colab_file')
        .child('${userId}_${taskId}_${DateTime.now().toIso8601String()}');

    // GET FILE URL
    await ref.putFile(file);
    final String urlImage = await ref.getDownloadURL();

    // OLD FILE IN MODEL
    List<FileTaskModel> oldFiles = data.file!;
    final int lastFileId;
    // NEW FILE IN MODEL
    FileTaskModel newFile;
    if (oldFiles.isEmpty) {
      newFile = FileTaskModel(
        id: 1,
        fileName: fileName,
        fileUrl: urlImage,
        memberName: data.memberName,
      );
    } else {
      lastFileId = oldFiles.last.id;
      newFile = FileTaskModel(
        id: lastFileId + 1,
        fileName: fileName,
        fileUrl: urlImage,
        memberName: data.memberName,
      );
    }

    // DATA REPORT
    var profileData = await _profileFirebase.getUser();
    var userReport = UserFieldModel(
      userId: profileData.userId!,
      username: profileData.username,
      email: profileData.email,
      job: profileData.job,
      photo: profileData.photo,
      fcmToken: profileData.fcmToken!,
    );
    final report = ReportModel(
      action: 'mengupload file',
      createdAt: DateTime.now(),
      noteId: noteId,
      fileName: fileName,
      fileUrl: urlImage,
      userData: userReport,
    );

    // ADD NEW FILE TO OLD FILE
    oldFiles.add(newFile);
    // POST TO FIREBASE
    await taskRef.update({
      'file': oldFiles.map((e) => e.toJson()),
      'is_uploaded': true,
    });
    // POST REPORT TO FIREBASE
    await _reportFirebase.postReport(report);
  }

  // Delete file
  Future deleteFileTask(int fileId, String taskId) async {
    final taskRef = _firestore.collection('task_member').doc(taskId);
    // final userId = FirebaseAuth.instance.currentUser!.uid;
    final response = await _firestore
        .collection('task_member')
        .doc(taskId)
        .get();
    // BEGIN DATA TASK MEMBER
    final data = TaskModel.fromJson(response.id, response.data()!);
    // OLD FILE IN MODEL
    List<FileTaskModel> oldFiles = data.file!;
    oldFiles.removeWhere((element) => element.id == fileId);
    if (oldFiles.isEmpty) {
      await taskRef.update({
        'file': oldFiles.map((e) => e.toJson()),
        'is_uploaded': false,
      });
    } else {
      // POST TO FIREBASE
      await taskRef.update({
        'file': oldFiles.map((e) => e.toJson()),
        'is_uploaded': true,
      });
    }
  }
}
