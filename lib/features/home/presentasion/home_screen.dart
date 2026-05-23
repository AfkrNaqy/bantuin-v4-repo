import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_expandable_fab/flutter_expandable_fab.dart';
import 'package:intl/date_symbol_data_local.dart';

import '../../../core/constants/constant.dart';
import '../../../core/widgets/buttons/btn_small.dart';
import '../../auth/presentasion/login_screen.dart';
import '../../note/data/blocs/note_bloc/note_bloc.dart';
import '../../note/presentasion/components/card_member_comp.dart';
import '../../note/presentasion/components/card_note.dart';
import '../../note/presentasion/note_form/create_note_form.dart';
import '../../note/presentasion/note_voice/note_voice_screen.dart';
import '../../notification/data/cubit/notification_cubit.dart';
import '../../notification/presentasion/notification_screen.dart';
import '../../profile/data/bloc/profile_bloc.dart';
import 'widgets/home_username.dart';
import 'widgets/loading_shimmer/loading_note.dart';
import 'widgets/loading_shimmer/loading_point.dart';
import 'widgets/point_home_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var noteQuota = 0;

  @override
  void initState() {
    context.read<ProfileBloc>().add(
      const ProfileEvent.onStarted(),
    ); // BELUM FINISH
    context.read<NoteBloc>().add(const NoteEvent.onFetch());
    initializeDateFormatting('id_ID', null);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 80,
        titleSpacing: 15,
        title: const HomeUserName(),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 20, top: 20),
            child: Stack(
              children: [
                IconButton(
                  splashRadius: 20,
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => const NotificationScreen(),
                      ),
                    );
                  },
                  icon: const Icon(
                    Icons.notifications_none_outlined,
                    color: AppColorNeutral.neutral4,
                    size: 30,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          BlocBuilder<ProfileBloc, ProfileState>(
            builder: (context, state) {
              return state.maybeWhen(
                orElse: () {
                  return Container();
                },
                loading: () {
                  return const LoadingPoint();
                },
                success: (userProfile) {
                  context.read<NotificationCubit>().fetchNotification(
                    userProfile.userId!,
                  );
                  return PoinHomeCard(userData: userProfile);
                },
              );
            },
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height * 0.68,
            child: SingleChildScrollView(
              child: BlocBuilder<NoteBloc, NoteState>(
                builder: (context, state) {
                  return state.maybeWhen(
                    orElse: () {
                      return Container();
                    },
                    loading: () {
                      return const LoadingNote();
                    },
                    success: (noteModel, userData) {
                      noteQuota = userData.notesCount;
                      if (noteModel.isEmpty) {
                        return SizedBox(
                          height: MediaQuery.of(context).size.height * 0.6,
                          width: MediaQuery.of(context).size.width,
                          child: const Center(child: Text("Note Kosong")),
                        );
                      } else {
                        return Container(
                          height: MediaQuery.of(context).size.height * 0.75,
                          width: MediaQuery.of(context).size.width,
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: ListView.builder(
                            itemCount: noteModel.length,
                            itemBuilder: (context, index) {
                              final data = noteModel[index];
                              final noteType = data.noteType;
                              switch (noteType) {
                                case 'collaboration':
                                  if (data.userId == userData.userId!) {
                                    return CardNote(note: data);
                                  } else {
                                    return CardMemberComp(noteDetail: data);
                                  }
                                case 'team':
                                  if (data.userId == userData.userId!) {
                                    return CardNote(note: data);
                                  } else {
                                    return CardMemberComp(noteDetail: data);
                                  }
                                default:
                              }
                              return CardNote(note: data);
                            },
                          ),
                        );
                      }
                    },
                    error: (message) {
                      if (message == 'Maaf kuota catatan anda habis') {
                        context.read<NoteBloc>().add(const NoteEvent.onFetch());
                      }
                      return Column(
                        children: [
                          Text(message, style: AppFont.regular20),
                          BtnSmall(
                            title: "Login Ulang",
                            titleColor: AppColorNeutral.neutral1,
                            overColor: AppColorPrimary.primary3,
                            btnColor: AppColorPrimary.primary6,
                            onClick: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const LoginScreen(),
                                ),
                              );
                            },
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: ExpandableFab.location,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 85.0),
        child: ExpandableFab(
          type: ExpandableFabType.up,
          distance: 70,
          openButtonBuilder: RotateFloatingActionButtonBuilder(
            heroTag: null,
            child: const Icon(Icons.menu, color: AppColorNeutral.neutral1),
            backgroundColor: AppColorPrimary.primary6,
          ),
          closeButtonBuilder: DefaultFloatingActionButtonBuilder(
            child: const Icon(Icons.close, color: AppColorRed.red6),
            backgroundColor: AppColorRed.red3,
            fabSize: ExpandableFabSize.regular,
          ),
          children: [
            FloatingActionButton(
              heroTag: "btnNoteNew",
              backgroundColor: AppColorPrimary.primary6,
              child: const Icon(
                Icons.note_add,
                size: 30,
                color: AppColorNeutral.neutral1,
              ),
              onPressed: () {
                if (noteQuota < 1) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Maaf kuota tidak cukup'),
                      backgroundColor: AppColorRed.red6,
                    ),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CreateNoteForm()),
                  );
                }
              },
            ),
            FloatingActionButton(
              heroTag: "btnVoice",
              backgroundColor: AppColorPrimary.primary6,
              child: const Icon(
                Icons.mic,
                size: 30,
                color: AppColorNeutral.neutral1,
              ),
              onPressed: () async {
                if (noteQuota < 1) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Maaf kuota tidak cukup'),
                      backgroundColor: AppColorRed.red6,
                    ),
                  );
                } else {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NoteVoiceScreen(),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
