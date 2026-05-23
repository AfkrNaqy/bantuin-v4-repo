import 'package:bantuin_app_v4/features/team/presentasion/components/card_note_member_team.dart';
import 'package:bantuin_app_v4/features/team/presentasion/components/card_note_team.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_expandable_fab/flutter_expandable_fab.dart';

import '../../../core/constants/constant.dart';
import '../../../core/widgets/buttons/btn_small.dart';
import '../../home/presentasion/widgets/loading_shimmer/loading_note.dart';
import '../data/blocs/note_bloc/note_bloc.dart';
import 'components/card_member_comp.dart';
import 'components/card_note.dart';
import 'note_form/create_note_form.dart';
import 'note_voice/note_voice_screen.dart';

class NoteScreen extends StatefulWidget {
  const NoteScreen({super.key});

  @override
  State<NoteScreen> createState() => _NoteScreenState();
}

class _NoteScreenState extends State<NoteScreen> with TickerProviderStateMixin {
  late TabController tabController;
  var noteQuota = 0;
  @override
  void initState() {
    tabController = TabController(length: 2, vsync: this);
    context.read<NoteBloc>().add(const NoteEvent.onFetch());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text('Catatan', style: AppFont.regular20),
        bottom: TabBar(
          automaticIndicatorColorAdjustment: false,
          dividerColor: AppColorNeutral.neutral3,
          indicatorColor: AppColorPrimary.primary6,
          labelColor: AppColorPrimary.primary6,
          labelStyle: AppFont.semiBold16,
          labelPadding: const EdgeInsets.only(bottom: 15),
          unselectedLabelColor: AppColorNeutral.neutral7,
          controller: tabController,
          tabs: [
            Container(
              margin: const EdgeInsets.only(top: 10.0),
              alignment: Alignment.center,
              child: const Text("Berjalan"),
            ),
            Container(
              margin: const EdgeInsets.only(top: 10.0),
              alignment: Alignment.center,
              child: const Text("Berlalu"),
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: tabController,
        children: [
          //Upcoming Note
          BlocBuilder<NoteBloc, NoteState>(
            builder: (context, noteState) {
              return noteState.maybeWhen(
                orElse: () {
                  return const Text('Something wrong!!!');
                },
                successPost: () {
                  return Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: MediaQuery.of(context).size.width * 0.32,
                      vertical: MediaQuery.of(context).size.height * 0.4,
                    ),
                    child: BtnSmall(
                      title: 'Muat ulang',
                      titleColor: AppColorNeutral.neutral1,
                      overColor: AppColorPrimary.primary3,
                      btnColor: AppColorPrimary.primary6,
                      onClick: () {
                        context.read<NoteBloc>().add(const NoteEvent.onFetch());
                      },
                    ),
                  );
                },
                loading: () {
                  return const LoadingNote();
                },
                success: (noteModel, userData) {
                  final data = noteModel
                      .where(
                        (element) => element.eventDate.isAfter(DateTime.now()),
                      )
                      .toList();
                  noteQuota = userData.notesCount;
                  if (data.isEmpty) {
                    return const Center(child: Text("Note Kosong"));
                  } else {
                    return ListView.builder(
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        final note = data[index];
                        String noteType = note.noteType;
                        switch (noteType) {
                          case 'collaboration':
                            if (note.userId == userData.userId!) {
                              return CardNote(note: note);
                            } else {
                              return CardMemberComp(noteDetail: note);
                            }
                          case 'team':
                            if (note.userId == userData.userId!) {
                              return CardNoteTeam(
                                noteModel: note,
                                isWorkspace: false,
                              );
                            } else {
                              return CardNoteMemberTeam(
                                noteDetail: note,
                                isWorkspace: false,
                              );
                            }
                          default:
                        }
                        // if (note.noteType == 'collaboration') {
                        //   if (note.userId == userData.userId!) {
                        //     return CardNote(note: note);
                        //   } else {
                        //     return CardMemberComp(noteDetail: note);
                        //   }
                        // }
                        return CardNote(note: note);
                      },
                    );
                  }
                },
                error: (message) {
                  if (message == 'Maaf kuota catatan anda habis') {
                    context.read<NoteBloc>().add(const NoteEvent.onFetch());
                  }
                  return Center(child: Text(message));
                },
              );
            },
          ),
          //PASSED NOTE
          BlocBuilder<NoteBloc, NoteState>(
            builder: (context, noteState) {
              return noteState.maybeWhen(
                orElse: () {
                  return const Center(child: Text("Gagal mengambil note!!!"));
                },
                loading: () {
                  return const LoadingNote();
                },
                success: (noteModel, userData) {
                  final data = noteModel
                      .where(
                        (element) => element.eventDate.isBefore(DateTime.now()),
                      )
                      .toList();
                  if (data.isEmpty) {
                    return const Center(child: Text("Note Kosong"));
                  } else {
                    return ListView.builder(
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        final note = data[index];
                        final noteType = note.noteType;
                        switch (noteType) {
                          case 'collaboration':
                            if (note.userId == userData.userId!) {
                              return CardNote(note: note);
                            } else {
                              return CardMemberComp(noteDetail: note);
                            }
                          case 'team':
                            if (note.userId == userData.userId!) {
                              return CardNoteTeam(
                                noteModel: note,
                                isWorkspace: false,
                              );
                            } else {
                              return CardNoteMemberTeam(
                                noteDetail: note,
                                isWorkspace: false,
                              );
                            }
                          default:
                        }
                        // if (note.noteType == 'collaboration') {
                        //   if (note.userId == userData.userId!) {
                        //     return CardNote(note: note);
                        //   } else {
                        //     return CardMemberComp(noteDetail: note);
                        //   }
                        // }
                        return CardNote(note: note);
                      },
                    );
                    // ListView.builder(
                    //   itemCount: data.length,
                    //   itemBuilder: (context, index) {
                    //     final note = data[index];
                    //     // untuk mengambil data user
                    //     final userId = note.note.userId;
                    //     context
                    //         .read<ProfileBloc>()
                    //         .add(ProfileEvent.onGetUserById(userId));
                    //     return CardNote(
                    //       note: note,
                    //     );
                    //   },
                    // );
                  }
                },
                error: (message) {
                  if (message == 'Maaf kuota catatan anda habis') {
                    context.read<NoteBloc>().add(const NoteEvent.onFetch());
                  }
                  return Center(child: Text(message));
                },
              );
            },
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
