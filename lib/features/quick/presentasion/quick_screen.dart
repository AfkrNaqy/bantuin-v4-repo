import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../core/constants/constant.dart';
import '../../../core/widgets/bottom_navigation/bottom_navigation.dart';
import '../../home/presentasion/home_screen.dart';
import '../../note/presentasion/note_voice/note_voice_screen.dart';
import 'new_all_invitation.dart';
import 'new_all_note_today.dart';

class QuickScreen extends StatefulWidget {
  const QuickScreen({super.key});

  @override
  State<QuickScreen> createState() => _QuickScreenState();
}

class _QuickScreenState extends State<QuickScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              "assets/images/Logo_No_Text.svg",
              height: 140,
              width: 180,
            ),
            const SizedBox(height: 150),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const NewAllNoteToday(),
                      ),
                    );
                  },
                  style: ButtonStyle(
                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    // minimumSize: WidgetStatePropertyAll(Size(100, 145)),
                    // maximumSize: WidgetStatePropertyAll(Size(200, 145)),
                    fixedSize: const WidgetStatePropertyAll(Size(180, 145)),
                    backgroundColor: const WidgetStatePropertyAll(
                      AppColorPrimary.primary6,
                    ),
                    overlayColor: const WidgetStatePropertyAll(
                      AppColorPrimary.primary3,
                    ),
                  ),
                  child: Container(
                    alignment: Alignment.center,
                    // padding:
                    //     const EdgeInsets.symmetric(vertical: 24, horizontal: 8),
                    // decoration: BoxDecoration(
                    //   borderRadius: BorderRadius.circular(6),
                    //   color: AppColorPrimary.primary3,
                    // ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          "assets/icons/Task 2.svg",
                          height: 50,
                          width: 50,
                          // ignore: deprecated_member_use
                          color: AppColorNeutral.neutral1,
                        ),
                        // const Icon(
                        //   Icons.book_outlined,
                        //   size: 50,
                        //   color: AppColorNeutral.neutral1,
                        // ),
                        const SizedBox(height: 24),
                        Text(
                          "Cek Jadwal Hari Ini",
                          style: AppFont.medium14.copyWith(
                            color: AppColorNeutral.neutral1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const NewAllInvitation(),
                      ),
                    );
                  },
                  style: ButtonStyle(
                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                    // minimumSize: WidgetStatePropertyAll(Size(170, 145)),
                    fixedSize: const WidgetStatePropertyAll(Size(180, 145)),
                    backgroundColor: const WidgetStatePropertyAll(
                      AppColorPrimary.primary6,
                    ),
                    overlayColor: const WidgetStatePropertyAll(
                      AppColorPrimary.primary3,
                    ),
                  ),
                  child: Container(
                    alignment: Alignment.center,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          "assets/icons/email.svg",
                          height: 50,
                          width: 50,
                          // ignore: deprecated_member_use
                          color: AppColorNeutral.neutral1,
                        ),
                        const SizedBox(height: 24),
                        Text(
                          "Cek Undangan\n Hari Ini",
                          textAlign: TextAlign.center,
                          style: AppFont.medium14.copyWith(
                            color: AppColorNeutral.neutral1,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NoteVoiceScreen(),
                  ),
                );
              },
              style: ButtonStyle(
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                // minimumSize: WidgetStatePropertyAll(Size(170, 145)),
                fixedSize: const WidgetStatePropertyAll(Size(170, 150)),
                backgroundColor: const WidgetStatePropertyAll(
                  AppColorPrimary.primary6,
                ),
                overlayColor: const WidgetStatePropertyAll(
                  AppColorPrimary.primary3,
                ),
              ),
              child: Container(
                alignment: Alignment.center,
                // padding:
                //     const EdgeInsets.symmetric(vertical: 24, horizontal: 8),
                // decoration: BoxDecoration(
                //   borderRadius: BorderRadius.circular(6),
                //   color: AppColorPrimary.primary3,
                // ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.mic_none_rounded,
                      size: 50,
                      color: AppColorNeutral.neutral1,
                    ),
                    const SizedBox(height: 24),
                    Text(
                      "Buat Catatan Dengan Voice",
                      textAlign: TextAlign.center,
                      style: AppFont.medium14.copyWith(
                        color: AppColorNeutral.neutral1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Container(
        height: 60,
        margin: const EdgeInsets.only(left: 16, right: 16, bottom: 20),
        decoration: BoxDecoration(
          border: Border.all(color: AppColorPrimary.primary6),
          borderRadius: BorderRadius.circular(6),
        ),
        child: InkWell(
          onTap: () {
            //Navigato To Home Page
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    BottomNav(currentScreen: HomeScreen(), currentTab: 0),
              ),
            );
          },
          splashColor: AppColorPrimary.primary3,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Lanjut Ke Halaman Home',
                  style: AppFont.medium16.copyWith(
                    color: AppColorPrimary.primary6,
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_rounded,
                  color: AppColorPrimary.primary6,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
