import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../datasources/auth_firebase.dart';

part 'forgot_password_event.dart';
part 'forgot_password_state.dart';
part 'forgot_password_bloc.freezed.dart';

class ForgotPasswordBloc
    extends Bloc<ForgotPasswordEvent, ForgotPasswordState> {
  ForgotPasswordBloc() : super(_Initial()) {
    AuthFirebase _authFire = AuthFirebase();
    on<_OnChange>((event, emit) async {
      emit(ForgotPasswordState.loading());
      try {
        await _authFire.resetPassword(event.email);
        emit(const ForgotPasswordState.success('Link reset password sudah kami kirim di email anda'));
      } catch (e) {
        emit(ForgotPasswordState.error(e.toString()));
      }
    });
  }
}
