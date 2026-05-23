import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../core/constants/constant.dart';
import '../../../core/widgets/buttons/btn_box.dart';
import '../auth/presentasion/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    // _checkAuth();
    super.initState();
  }

  // Future<void> _checkAuth() async {
  //   await Future.delayed(
  //     Duration(seconds: 2),
  //     () {
  //       Navigator.pushReplacement(
  //           context,
  //           MaterialPageRoute(
  //             builder: (context) => LoginScreen(),
  //           ));
  //     },
  //   );
  // }

  @override
  void dispose() {
    // TODO: implement dispose
    // _checkAuth();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        height: MediaQuery.of(context).size.height,
        alignment: Alignment.center,
        child: SvgPicture.asset(
          "assets/images/Logo_No_Text.svg",
          height: 180,
          width: 180,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Container(
        width: MediaQuery.of(context).size.width - 32,
        height: 70,
        padding: const EdgeInsets.only(bottom: 16.0),
        child: BtnBox(
          btnTtext: "Masuk Ke Aplikasi",
          btnColor: AppColorPrimary.primary6,
          textColor: AppColorNeutral.neutral1,
          onClick: () {
            Navigator.pushReplacement(
                context, MaterialPageRoute(builder: (context) => const LoginScreen()));
          },
        ),
        // BtnTextReguler(
        //   title: "Masuk ke Aplikasi",
        //   titleColor: AppColorPrimary.primary6,
        //   overColor: AppColorPrimary.primary3,
        //   outColor: AppColorPrimary.primary6,
        //   onClick: () {
        //     // Navigator.pushReplacement(
        //     //     context, MaterialPageRoute(builder: (context) => LoginScreen()));
        //   },
        // ),
      ),
    );
  }
}
