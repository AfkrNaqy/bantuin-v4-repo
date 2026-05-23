import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import '../../../invitation/data/datasources/invitation_firebase.dart';
import '../../../notification/data/datasources/notification_firebase.dart';
import '../model/fire_register.dart';

class AuthFirebase {
  FirebaseAuth _auth = FirebaseAuth.instance;
  // final _userData = FirebaseAuth.instance.currentUser;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final NotificationFirebase _notifFirebase = NotificationFirebase();
  final InvitationFirebase _invFirebase = InvitationFirebase();

  Stream<User?> get streamAuthStatus => _auth.authStateChanges();

  Future<UserCredential> login(String email, String password) async {
    final token = await FirebaseMessaging.instance.getToken();
    try {
      final response = await _auth.signInWithEmailAndPassword(
          email: email, password: password);
      String oldToken = await _firestore
          .collection('user')
          .doc(response.user!.uid)
          .get()
          .then(
            (value) => value.data()!['fcm_token'],
          );
      if (token! == oldToken) {
        // Jika sudah login terus logout
        final newToken = await FirebaseMessaging.instance.getToken();
        await _firestore
            .collection('user')
            .doc(response.user!.uid)
            .update({'fcm_token': newToken});
        await _notifFirebase.updateFcmToken(newToken!, response.user!.uid);
        await _invFirebase.updateTokenInv(response.user!.uid, newToken);
      } else {
        // Jika pertama login
        await _firestore
            .collection('user')
            .doc(response.user!.uid)
            .update({'fcm_token': token});
        await _notifFirebase.updateFcmToken(token, response.user!.uid);
        await _invFirebase.updateTokenInv(response.user!.uid, token);
      }
      return response;
    } catch (e) {
      rethrow;
    }
  }

  Future register(FireRegister request, String password) async {
    final token = await FirebaseMessaging.instance.getToken();
    try {
      final _userCredential = await _auth.createUserWithEmailAndPassword(
          email: request.email, password: password);
      final uid = _userCredential.user!.uid;
      final dataRegister = FireRegister(
        username: request.username,
        phone: request.phone,
        job: request.job,
        email: request.email,
        point: request.point,
        noteCount: request.noteCount,
        fcmToken: token,
      );
      await _firestore.collection('user').doc(uid).set(dataRegister.toJson());
    } catch (e) {
      rethrow;
    }
  }

  Future sendVerificationEmail() async {
    try {
      await _auth.currentUser!.sendEmailVerification();
    } catch (e) {
      rethrow;
    }
  }

  Future logout() async {
    try {
      await _auth.signOut();
      await FirebaseMessaging.instance.deleteToken();
    } catch (e) {
      rethrow;
    }
  }

  Future resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseException catch (e) {
      return e;
    }
  }
}
