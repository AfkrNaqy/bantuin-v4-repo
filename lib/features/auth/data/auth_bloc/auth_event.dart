part of 'auth_bloc.dart';

@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.started() = _Started;
  const factory AuthEvent.login(FireLogin loginModel) = _Login;
  const factory AuthEvent.register(FireRegister registerModel, String password) = _Register;
  const factory AuthEvent.logout() = _Logout;
}
