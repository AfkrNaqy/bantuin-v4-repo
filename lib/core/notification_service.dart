import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:bantuin_app_v4/main.dart';

import '../features/invitation/presentasion/invitation_screen.dart';
import '../features/note/presentasion/note_screen.dart';
import 'widgets/bottom_navigation/bottom_navigation.dart';


@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await NotificationService.instance.setupFlutterNotifications();
  await NotificationService.instance.showNotification(message);
}

class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final _messaging = FirebaseMessaging.instance;
  final _localNotifications = FlutterLocalNotificationsPlugin();
  bool _isFlutterLocalNotificationInitialized = false;

  Future<void> initialize() async {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // Request permission
    await _requestPermission();

    //setup message
    await _setupMessageHandler();
  }

  Future<void> _requestPermission() async {
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: true,
      announcement: true,
      carPlay: true,
      criticalAlert: true,
    );

    print('Permission status : ${settings.authorizationStatus}');
  }

  Future<void> setupFlutterNotifications() async {
    if (_isFlutterLocalNotificationInitialized) {
      return;
    }

    // android setup
    const channel = AndroidNotificationChannel(
      'high_importance_channel',
      'High Importance Notifications',
      description: 'This channel is used for important notifications.',
      importance: Importance.high,
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);

    const initializedSettingAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    final initializationSettings =
        InitializationSettings(android: initializedSettingAndroid);

    await _localNotifications.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (details) {},
    );

    _isFlutterLocalNotificationInitialized = true;
  }

  Future<void> showNotification(RemoteMessage message) async {
    RemoteNotification? notification = message.notification;
    AndroidNotification? android = message.notification!.android;

    if (notification != null && android != null) {
      _localNotifications.show(
        notification.hashCode,
        notification.title,
        notification.body,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            'high_importance_channel',
            'High Importance Notifications',
            channelDescription:
                'This channel is used for important notifications.',
            importance: Importance.high,
            priority: Priority.high,
            icon: '@mipmap/ic_launcher',
          ),
        ),
        payload: message.data.toString(),
      );
    }
  }

  Future<void> _setupMessageHandler() async {
    //foreground message
    FirebaseMessaging.onMessage.listen(
      (message) {
        showNotification(message);
      },
    );

    //background message
    FirebaseMessaging.onMessageOpenedApp.listen(_handlerBackgroundMessage);

    //opened app
    final initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      _handlerBackgroundMessage(initialMessage);
    }
  }

  void _handlerBackgroundMessage(RemoteMessage message) {
    // showNotification(message);
    String messageType = message.data['type'];
    if (navigatorKey.currentState != null) {
      if (messageType == 'note') {
        navigatorKey.currentState!.pushReplacement(MaterialPageRoute(
          builder: (context) =>
              BottomNav(currentScreen: const NoteScreen(), currentTab: 1),
        ));
      }
      if (messageType == 'inv') {
        navigatorKey.currentState!.pushReplacement(MaterialPageRoute(
          builder: (context) =>
              BottomNav(currentScreen: const InvitationScreen(), currentTab: 2),
        ));
      }
    } else {
      print('Error : ada yang null');
    }
  }
}
