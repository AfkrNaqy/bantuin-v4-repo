import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../datasources/profile_firebase.dart';
import '../models/profile_model.dart';

part 'profile_event.dart';
part 'profile_state.dart';
part 'profile_bloc.freezed.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  // final _profileRepo = ProfileRepo();
  final _profileFire = ProfileFirebase();
  ProfileBloc() : super(_Initial()) {
    on<_OnStarted>((event, emit) async {
      // TODO: implement event handler
      emit(ProfileState.loading());
      try {
        final response = await _profileFire.getUser();
        emit(ProfileState.success(response));
      } catch (e) {
        emit(ProfileState.error(e.toString()));
      }
    });

    on<_OnGetUserById>((event, emit) async {
      // TODO: implement event handler
      emit(ProfileState.loading());
      try {
        final response = await _profileFire.getUserById(event.userId);
        emit(ProfileState.success(response));
      } catch (e) {
        emit(ProfileState.error(e.toString()));
      }
    });

    on<_OnEditProfile>((event, emit) async {
      // TODO: implement event handler
      emit(ProfileState.loading());
      // final username = event.user.username;
      // ProfileModel request = event.user.copyWith(
      //   username: event.user.username,
      //   phone: event.user.phone,
      //   job: event.user.job,
      // );
      // Hit Profile Firebase Service
      try {
        await _profileFire.editProfile(event.user);
      } on FirebaseException catch (e) {
        emit(ProfileState.error(e.toString()));
      }

      // try {} catch (e) {
      //   emit(ProfileState.error(e.toString()));
      // }

      //GET NEW DATA USER
      try {
        // final userData = await _profileFire.getUser();
        // await _profileFire.updateUserFieldNote(userData);
        // await _profileFire.updateUserFieldInvitation(userData);
        // await _profileFire.updateUserFieldReport(userData);
        final response = await _profileFire.getUser();
        emit(ProfileState.success(response));
      } catch (e) {
        emit(ProfileState.error(e.toString()));
      }
    });

    on<_OnEditPassword>((event, emit) async {
      emit(const ProfileState.loading());
      // Hit Profile Firebase Service
      try {
        await _profileFire.editPassword(event.newPassword);
        Future.delayed(Duration(seconds: 5));
        emit(const ProfileState.successPost());
      } catch (e) {
        emit(ProfileState.error(e.toString()));
        rethrow;
      }

      //GET NEW DATA USER
      // try {
      //   final response = await _profileFire.getUser();
      //   emit(ProfileState.success(response));
      // } catch (e) {
      //   emit(ProfileState.error(e.toString()));
      // }
    });

    on<_OnEditImage>((event, emit) async {
      // TODO: implement event handler
      emit(ProfileState.loading());
      final response = await _profileFire.editImage(event.file);
      if (response == '') {
        emit(ProfileState.error("Terjadi Kesalahan!"));
      }
      try {
        Future.delayed(Duration(seconds: 5));
        final userData = await _profileFire.getUser();
        await _profileFire.editProfile(userData);
        // await _profileFire.updateUserFieldNote(userData);
        // await _profileFire.updateUserFieldInvitation(userData);
        // await _profileFire.updateUserFieldReport(userData);
        // await _profileFire.updateUserFieldTeam(userData);
      } catch (e) {
        emit(ProfileState.error(e.toString()));
      }
      //GET USER
      try {
        final response = await _profileFire.getUser();
        emit(ProfileState.success(response));
      } catch (e) {
        emit(ProfileState.error(e.toString()));
      }
    });

    //   //GET NEW DATA USER
    //   final getResponse = await _profileRepo.getUser();
    //   if (getResponse == null) {
    //     emit(ProfileState.error("Something wrong!!!"));
    //   } else {
    //     userData = getResponse;
    //     emit(ProfileState.success(getResponse));
    //   }
    // });

    on<_OnNoteReduction>((event, emit) async {
      emit(const ProfileState.loading());
      final response = await _profileFire.getUser();
      int newNote = response.notesCount - 1;
      await _profileFire.noteReduction(response.userId!, newNote);

      try {
        final response = await _profileFire.getUser();
        emit(ProfileState.success(response));
      } catch (e) {
        emit(ProfileState.error(e.toString()));
      }
    });

    on<_OnAddPoint>((event, emit) async {
      emit(const ProfileState.loading());
      final response = await _profileFire.getUser();
      int newPoint = response.point + 100;
      await _profileFire.addPointUser(response.userId!, newPoint);

      try {
        final response = await _profileFire.getUser();
        emit(ProfileState.success(response));
      } catch (e) {
        emit(ProfileState.error(e.toString()));
      }
    });
  }
}
