import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../datasources/report_firebase.dart';
import '../../model/report_model.dart';


part 'report_state.dart';
part 'report_cubit.freezed.dart';

class ReportCubit extends Cubit<ReportState> {
  ReportCubit() : super(ReportState.initial());

  Future<void> getReport(String noteId) async {
    ReportFirebase reportFirestore = ReportFirebase();
    emit(const ReportState.loading());
    final response = await reportFirestore.fetchReport();
    final result = response
        .where((element) => element.noteId == noteId)
        .toList();
    try {
      emit(ReportState.success(result));
    } on FirebaseException catch (e) {
      emit(ReportState.error(e.toString()));
    }
  }
}
