import 'package:cloud_firestore/cloud_firestore.dart';

import '../model/report_model.dart';

class ReportFirebase {
  final FirebaseFirestore _reportFirestore = FirebaseFirestore.instance;

  Future<List<ReportModel>> fetchReport() async {
    final response =
        await _reportFirestore.collection('report').orderBy('created_at').get();
    final result = response.docs
        .map(
          (e) => ReportModel.fromJson(e.id, e.data()),
        )
        .toList();
    return result;
  }

  Future postReport(ReportModel request) async {
    try {
      await _reportFirestore.collection('report').add(request.toJson());
    } on FirebaseException catch (e) {
      return e;
    }
  }

  Future deleteReport(String noteId) async {
    try {
      final listReport = await fetchReport();
      for (var element in listReport) {
        if (element.noteId == noteId) {
          await _reportFirestore
              .collection('report')
              .doc(element.reportId)
              .delete();
        }
      }
    } catch (e) {
      rethrow;
    }
  }
}
