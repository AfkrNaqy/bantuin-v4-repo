import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:bantuin_app_v4/firebase_options.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_fonts/google_fonts.dart';

import 'core/common_bloc.dart';
import 'core/constants/constant.dart';
import 'core/notification_service.dart';
import 'features/auth/data/datasources/auth_firebase.dart';
import 'features/auth/presentasion/verify_screen.dart';
import 'features/quick/presentasion/quick_screen.dart';
import 'features/splash/splash_screen.dart';

final navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await FlutterDownloader.initialize(debug:true);
  await NotificationService.instance.initialize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authStream = AuthFirebase();
    return MultiBlocProvider(
        providers: CommonBloc.blocProvider,
        child: MaterialApp(
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          title: 'Bantu.In App',
          navigatorKey: navigatorKey,
          theme: ThemeData(
            scaffoldBackgroundColor: AppColorNeutral.neutral1,
            colorScheme:
                ColorScheme.fromSeed(seedColor: AppColorPrimary.primary6),
            useMaterial3: true,
            textTheme: GoogleFonts.quicksandTextTheme(
              Theme.of(context).textTheme,
            ),
            appBarTheme: AppBarTheme(
              backgroundColor: AppColorNeutral.neutral1,
              elevation: 1,
              shadowColor: AppColorNeutral.neutral2,
              titleTextStyle: GoogleFonts.ibmPlexSans(
                color: AppColorPrimary.primary6,
                fontSize: 16.0,
                fontWeight: FontWeight.w500,
              ),
              iconTheme: const IconThemeData(
                color: AppColorPrimary.primary6,
              ),
            ),
          ),
          // home: AlarmRing(),
          home: StreamBuilder(
            stream: authStream.streamAuthStatus,
            builder: (context, snapshot) {
              if (snapshot.data != null) {
                if (snapshot.data!.emailVerified == false) {
                  return const VerifyScreen();
                }
                return const QuickScreen();
              }
              return const SplashScreen();
            },
          ),
        ));
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
