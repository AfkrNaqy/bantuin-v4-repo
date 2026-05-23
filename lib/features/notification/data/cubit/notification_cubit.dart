import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../models/notification_model.dart';
import '../datasources/notification_firebase.dart';

part 'notification_state.dart';
part 'notification_cubit.freezed.dart';

class NotificationCubit extends Cubit<NotificationState> {
  NotificationCubit() : super(NotificationState.initial());
  final _notifFirebase = NotificationFirebase();

  Future<void> fetchNotification(String userId) async {
    emit(const NotificationState.loading());
    final response = await _notifFirebase.getNotification(userId);
    final result = response
        .where(
          (element) => element.eventDate.isBefore(DateTime.now()),
        )
        .map(
          (e) => e,
        )
        .toList();
    try {
      emit(NotificationState.success(result));
    } catch (e) {
      emit(NotificationState.error(e.toString()));
    }
  }

  Future<void> addNotification(NotificationModel notifDetail) async {
    await _notifFirebase.postNotification(notifDetail);
  }
}
