import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../constants/constant.dart';
import 'list_menu.dart';

// ignore: must_be_immutable
class BottomNav extends StatefulWidget {
  BottomNav({super.key, required this.currentScreen, required this.currentTab});
  Widget currentScreen;
  int currentTab;

  @override
  State<BottomNav> createState() =>
      // ignore: no_logic_in_create_state
      _BottomNavState(currentTab: currentTab, currentScreen: currentScreen);
}

class _BottomNavState extends State<BottomNav> {
  _BottomNavState({required this.currentTab, required this.currentScreen});
  Widget currentScreen;
  int currentTab;

  final PageStorageBucket bucket = PageStorageBucket();
  late ListMenu statusLayar;

  @override
  void initState() {
    // TODO: implement initState
    statusLayar = ListMenu(
      currentTab,
      currentScreen,
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return WillPopScope(
      onWillPop: () async {
        final shouldpop = await showDialog<bool>(
          barrierDismissible: false,
          context: context,
          builder: (context) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: const Text('Keluar Aplikasi'),
            content: const Text('Apakah kamu yakin keluar aplikasi?'),
            actionsAlignment: MainAxisAlignment.spaceBetween,
            actions: [
              TextButton(
                onPressed: () => SystemNavigator.pop(),
                child: const Text(
                  'Iya',
                  // style: GoogleFonts.ibmPlexSans(
                  //     fontSize: 14,
                  //     fontStyle: FontStyle.normal,
                  //     fontWeight: FontWeight.w500,
                  //     color: AppColorPrimary.primary6),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text(
                  'Tidak',
                  // style: GoogleFonts.ibmPlexSans(
                  //     fontSize: 14,
                  //     fontStyle: FontStyle.normal,
                  //     fontWeight: FontWeight.w500,
                  //     color: AppColorPrimary.primary6),
                ),
              )
            ],
          ),
        );
        return shouldpop!;
      },
      child: Scaffold(
        extendBody: true,
        body: PageStorage(
          child: statusLayar.screens[statusLayar.currentTab],
          bucket: bucket,
        ),
        bottomNavigationBar: BottomAppBar(
          shape: const CircularNotchedRectangle(),
          notchMargin: 5,
          elevation: 9,
          child: SizedBox(
            height: 85,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Home Icon
                SizedBox(
                  width: size.width * 0.195,
                  // height: 64,
                  child: MaterialButton(
                    onPressed: () {
                      setState(() {
                        statusLayar.currentTab = 0;
                        statusLayar.screens[0];
                      });
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          "assets/icons/Home.svg",
                          height: 26,
                          width: 26,
                          color: statusLayar.currentTab == 0
                              ? AppColorPrimary.primary6
                              : AppColorNeutral.neutral4,
                        ),
                        Text(
                          'Beranda',
                          style: AppFont.medium14.copyWith(
                              fontSize: 12,
                              color: statusLayar.currentTab == 0
                                  ? AppColorPrimary.primary6
                                  : AppColorNeutral.neutral4),
                        )
                      ],
                    ),
                  ),
                ),
                // Note Icon
                SizedBox(
                  width: size.width * 0.195,
                  child: MaterialButton(
                    onPressed: () {
                      setState(() {
                        statusLayar.currentTab = 1;
                        statusLayar.screens[1];
                      });
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          "assets/icons/Task 2.svg",
                          height: 26,
                          width: 26,
                          color: statusLayar.currentTab == 1
                              ? AppColorPrimary.primary6
                              : AppColorNeutral.neutral4,
                        ),
                        Text(
                          'Catatan',
                          style: AppFont.medium14.copyWith(
                              fontSize: 12,
                              color: statusLayar.currentTab == 1
                                  ? AppColorPrimary.primary6
                                  : AppColorNeutral.neutral4),
                        )
                      ],
                    ),
                  ),
                ),
                // Team Icon
                SizedBox(
                  width: size.width * 0.14,
                  child: MaterialButton(
                    minWidth: 9,
                    onPressed: () {
                      setState(() {
                        statusLayar.currentTab = 2;
                        statusLayar.screens[2];
                      });
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          "assets/icons/Team_Icon.svg",
                          height: 26,
                          width: 26,
                          color: statusLayar.currentTab == 2
                              ? AppColorPrimary.primary6
                              : AppColorNeutral.neutral4,
                        ),
                        Text(
                          'Tim',
                          style: AppFont.medium14.copyWith(
                              fontSize: 12,
                              color: statusLayar.currentTab == 2
                                  ? AppColorPrimary.primary6
                                  : AppColorNeutral.neutral4),
                          // style: GoogleFonts.ibmPlexSans(
                          //   fontSize: 9,
                          //   fontStyle: FontStyle.normal,
                          //   fontWeight: FontWeight.w500,
                          //   color: statusLayar.currentTab == 2
                          //       ? AppColorPrimary.primary6
                          //       : Colors.black,
                          // ),
                        )
                      ],
                    ),
                  ),
                ),
                // Invitation Icon
                SizedBox(
                  width: size.width * 0.218,
                  child: MaterialButton(
                    onPressed: () {
                      setState(() {
                        statusLayar.currentTab = 3;
                        statusLayar.screens[3];
                      });
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          "assets/icons/email.svg",
                          height: 26,
                          // width: 26,
                          color: statusLayar.currentTab == 3
                              ? AppColorPrimary.primary6
                              : AppColorNeutral.neutral4,
                        ),
                        Text(
                          'Undangan',
                          style: AppFont.medium14.copyWith(
                              fontSize: 12,
                              color: statusLayar.currentTab == 3
                                  ? AppColorPrimary.primary6
                                  : AppColorNeutral.neutral4),
                          // style: GoogleFonts.ibmPlexSans(
                          //   fontSize: 9,
                          //   fontStyle: FontStyle.normal,
                          //   fontWeight: FontWeight.w500,
                          //   color: statusLayar.currentTab == 2
                          //       ? AppColorPrimary.primary6
                          //       : Colors.black,
                          // ),
                        )
                      ],
                    ),
                  ),
                ),

                // Profile Icon
                SizedBox(
                  width: size.width * 0.16,
                  child: MaterialButton(
                    onPressed: () {
                      setState(() {
                        statusLayar.currentTab = 4;
                        statusLayar.screens[4];
                      });
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Icon(Icons.mail),
                        SvgPicture.asset(
                          "assets/icons/Avatar.svg",
                          height: 26,
                          width: 26,
                          color: statusLayar.currentTab == 4
                              ? AppColorPrimary.primary6
                              : AppColorNeutral.neutral4,
                        ),
                        Text(
                          'Profil',
                          style: AppFont.medium14.copyWith(
                              fontSize: 12,
                              color: statusLayar.currentTab == 4
                                  ? AppColorPrimary.primary6
                                  : AppColorNeutral.neutral4),
                          // style: GoogleFonts.ibmPlexSans(
                          //   fontSize: 8,
                          //   fontStyle: FontStyle.normal,
                          //   fontWeight: FontWeight.w500,
                          //   color: statusLayar.currentTab == 3
                          //       ? AppColorPrimary.primary6
                          //       : Colors.black,
                          // ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
