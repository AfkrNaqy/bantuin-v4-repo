import 'package:flutter/material.dart';

import '../../../features/home/presentasion/home_screen.dart';
import '../../../features/invitation/presentasion/invitation_screen.dart';
import '../../../features/note/presentasion/note_screen.dart';
import '../../../features/profile/presentasion/profile_screen.dart';
import '../../../features/team/presentasion/team_screen.dart';


class ListMenu {
  int currentTab = 0;
  List<Widget> screens = [];

  ListMenu(int tab, Widget screen) {
    currentTab = tab;
    screens = [
      const HomeScreen(),
      const NoteScreen(),
      const TeamScreen(),
      const InvitationScreen(),
      const ProfileScreen(),
    ];
  }
}
