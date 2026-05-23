import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../datasources/auth_firebase.dart';
import '../model/fire_login.dart';
import '../model/fire_register.dart';

part 'auth_event.dart';
part 'auth_state.dart';
part 'auth_bloc.freezed.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthFirebase _authFire = AuthFirebase();
  AuthBloc() : super(_Initial()) {
    on<_Started>(
      (event, emit) {
        emit(const AuthState.initial());
      },
    );
    on<_Login>((event, emit) async {
      // TODO: implement event handler
      emit(AuthState.loading());
      // FIREBASE
      try {
        final response = await _authFire.login(
            event.loginModel.email, event.loginModel.password);
        if (response.user!.emailVerified) {
          emit(const AuthState.success('Login Berhasil'));
        } else {
          emit(const AuthState.error('not_verified'));
        }
      } on FirebaseAuthException catch (e) {
        if (e.code == 'user-not-found') {
          emit(const AuthState.error('User tidak ditemukan'));
        } else if (e.code == 'wrong-password') {
          emit(const AuthState.error('Password salah'));
        }
      } catch (e) {
        emit(AuthState.error(e.toString()));
      }
    });

    on<_Register>((event, emit) async {
      // TODO: implement event handler
      emit(const AuthState.loading());
      // FIREBASE
      final data = FireRegister(
        username: event.registerModel.username,
        phone: event.registerModel.phone,
        job: event.registerModel.job,
        email: event.registerModel.email,
        point: 200,
        noteCount: 5,
      );
      try {
        await _authFire.register(data, event.password);
        await _authFire.sendVerificationEmail();
        emit(const AuthState.success(
            'Berhasil mendaftar, Silahkan verifikasi email terlebih dahulu'));
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          emit(const AuthState.error('Password terlalu lemah'));
        } else if (e.code == 'email-already-in-use') {
          emit(const AuthState.error('E-Mail sudah digunakan'));
        }
      } catch (e) {
        emit(AuthState.error(e.toString()));
      }
      // API
      // final response = await _authRepo.authRegister(event.registerModel);
      // if (response.status == 201) {
      //   emit(AuthState.success(response));
      // } else {
      //   emit(AuthState.error(response.message));
      // }
    });

    on<_Logout>((event, emit) async {
      emit(const AuthState.loading());
      try {
        await _authFire.logout();
        emit(const AuthState.success('Berhasil Keluar'));
      } on FirebaseException catch (e) {
        emit(AuthState.success(e.toString()));
      }
    });
  }
}
