import 'package:bantuin_app_v4/features/team/data/models/column_detail_model.dart';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../datasources/team_firebase.dart';

part 'column_detail_state.dart';
part 'column_detail_cubit.freezed.dart';

class ColumnDetailCubit extends Cubit<ColumnDetailState> {
  ColumnDetailCubit() : super(ColumnDetailState.initial());
  final _teamFirebase = TeamFirebase();

  Future<void> getListColumn(String teamId) async {
    emit(const _Loading());
    try {
      final response = await _teamFirebase.getColumn();
      final listColumn = response
          .where(
            (element) => element.teamId == teamId,
          )
          .toList();
      emit(_Success(listColumn));
    } on FirebaseException catch (e) {
      emit(_Error(e.toString()));
    }
  }
}
