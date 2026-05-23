import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/constants/constant.dart';
import '../../../core/widgets/buttons/btn_box.dart';
import '../data/datasources/auth_firebase.dart';


class VerifyScreen extends StatelessWidget {
  const VerifyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AuthFirebase _authFire = AuthFirebase();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        elevation: 0,
        toolbarHeight: 80,
        // leading: IconButton(
        //   onPressed: () {
        //     Navigator.pop(context);
        //   },
        //   icon: const Icon(Icons.arrow_back),
        //   color: Colors.black,
        // ),
        leading: const SizedBox(),
      ),
      body: Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.only(top: 20),
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                SvgPicture.asset(
                  "assets/images/Logo_No_Text.svg",
                  height: 150,
                ),
                const SizedBox(height: 48),
                Text(
                  'Email Verification',
                  style: AppFont.semiBold20.copyWith(fontSize: 28),
                ),
                const SizedBox(height: 20),
                Text(
                    'Link verifikasi sudah dikirim ke email anda\nmohon cek email anda',
                    textAlign: TextAlign.center,
                    style: AppFont.medium16),
                const SizedBox(height: 20),
                // const SizedBox(height: 20),
                const SizedBox(
                  width: 300,
                  child: Divider(),
                ),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    text: 'Belum mendapatkan email verifikasi? ',
                    style: AppFont.regular16w400,
                    children: [
                      TextSpan(
                        text: 'Kirim ulang',
                        style: AppFont.regular16w400
                            .copyWith(color: AppColorPrimary.primary6),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () async {
                            // navigasi ke halaman pendaftaran
                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(builder: (_) => RegisterScreen()),
                            // );
                            await _authFire.sendVerificationEmail();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                    'Link verifikasi e-mail sudah kami kirim ulang'),
                                backgroundColor: AppColorPrimary.primary6,
                              ),
                            );
                          },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                // BtnBox(
                //   btnTtext: "Kembali ke halaman login",
                //   btnColor: AppColorPrimary.primary6,
                //   textColor: AppColorNeutral.neutral1,
                //   onClick: () {
                //     Navigator.pop(context);
                //   },
                // ),
                // Align(
                //   alignment: Alignment.bottomCenter,
                //   child: BtnBox(
                //     btnTtext: "Kembali ke halaman login",
                //     btnColor: AppColorPrimary.primary6,
                //     textColor: AppColorNeutral.neutral1,
                //     onClick: () {
                //       Navigator.pop(context);
                //     },
                //   ),
                // ),
              ],
            ),
            Column(
              children: [
                BtnBox(
                  btnTtext: "Kembali ke halaman login",
                  btnColor: AppColorPrimary.primary6,
                  textColor: AppColorNeutral.neutral1,
                  onClick: () {
                    Navigator.pop(context);
                  },
                ),
              ],
            )
          ],
        ),
      ),

    );
  }
}
